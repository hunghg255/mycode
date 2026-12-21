//! Work off the main thread (Git commands, searches, blame): `work` runs on
//! a thread of its own, then `done` on the main thread, through the
//! mainthread plugin's queue. Nothing polls.
const std = @import("std");
const mainthread = @import("mainthread");

/// Runs `work(job)` on a thread, then `done(job)` on the main thread. The
/// job lives until `done`, which frees it.
pub fn spawn(comptime T: type, job: *T, comptime work: fn (*T) void, comptime done: fn (*T) void) !void {
    mainthread.init() catch {};
    const W = struct {
        fn thread(j: *T) void {
            defer leave();
            work(j);
            _ = post(j, back);
        }
        fn back(ctx: ?*anyopaque) callconv(.c) void {
            done(@ptrCast(@alignCast(ctx.?)));
        }
    };
    enter();
    const th = std.Thread.spawn(.{ .stack_size = 8 << 20 }, W.thread, .{job}) catch |err| {
        leave();
        return err;
    };
    th.detach();
}

/// Threads of the app's own (jobs, searches, folder watchers) still
/// running. They are detached, so closing a project never waits for one;
/// the app waits for them only as it ends, before its allocator goes.
var running: std.atomic.Value(u32) = .init(0);

/// Counts a thread about to start; `leave` is its last act.
pub fn enter() void {
    _ = running.fetchAdd(1, .acq_rel);
}

pub fn leave() void {
    _ = running.fetchSub(1, .acq_rel);
}

/// Waits for the app's threads as it ends, at most `limit_ms`, and says
/// whether they all finished. One still running (a watcher reading a huge
/// folder) would free into an allocator already gone: the caller then
/// ends the process rather than tear the allocator down under it.
pub fn drain(io: std.Io, limit_ms: u32) bool {
    var waited: u32 = 0;
    while (running.load(.acquire) > 0) : (waited += 10) {
        if (waited >= limit_ms) return false;
        io.sleep(.fromMilliseconds(10), .awake) catch {};
    }
    return true;
}

/// What is still there for a job's `done` to act on: a project closed while
/// its job ran is gone (main thread only).
var alive: std.AutoHashMapUnmanaged(usize, void) = .empty;

pub fn live(p: *const anyopaque, gpa: std.mem.Allocator) void {
    alive.put(gpa, @intFromPtr(p), {}) catch {};
}

pub fn gone(p: *const anyopaque) void {
    _ = alive.remove(@intFromPtr(p));
}

pub fn deinit(gpa: std.mem.Allocator) void {
    alive.deinit(gpa);
}

pub fn isAlive(p: *const anyopaque) bool {
    return alive.contains(@intFromPtr(p));
}

/// Asks every window for a frame: set by the app, called by a `done` that
/// changed what a window shows but knows no window of its own.
pub var on_wake: ?*const fn () void = null;

pub fn wake() void {
    if (on_wake) |f| f();
}

/// Posts `f(ctx)` to the main thread, from any thread. What is posted is
/// also kept in `pending` until it runs: work posted as the app ends would
/// otherwise never run, and never free what it carries; `flush` runs it.
/// True even when the platform's queue refused it: it then waits there for
/// `flush`, never run on the posting thread, whose `f` would touch the UI.
pub fn post(ctx: *anyopaque, f: mainthread.Func) bool {
    // Not the app's allocator: a thunk the platform's queue still holds as
    // the process ends outlives it.
    const t = std.heap.c_allocator.create(Thunk) catch return false;
    t.* = .{ .ctx = ctx, .f = f };
    lock.lock();
    pending.append(std.heap.c_allocator, t) catch {
        lock.unlock();
        std.heap.c_allocator.destroy(t);
        return false;
    };
    lock.unlock();
    _ = mainthread.post(t, Thunk.run);
    return true;
}

const Thunk = struct {
    ctx: *anyopaque,
    f: mainthread.Func,
    /// Run by `flush`: the platform's queue only frees it.
    flushed: bool = false,

    fn run(raw: ?*anyopaque) callconv(.c) void {
        const t: *Thunk = @ptrCast(@alignCast(raw.?));
        lock.lock();
        if (t.flushed) {
            lock.unlock();
            std.heap.c_allocator.destroy(t);
            return;
        }
        for (pending.items, 0..) |p, i| if (p == t) {
            _ = pending.swapRemove(i);
            break;
        };
        lock.unlock();
        const ctx = t.ctx;
        const f = t.f;
        std.heap.c_allocator.destroy(t);
        f(ctx);
    }
};

/// Guards `pending`, held for a few instructions only.
const lock = struct {
    var held: std.atomic.Value(bool) = .init(false);
    fn lock() void {
        while (held.cmpxchgWeak(false, true, .acquire, .monotonic) != null) std.atomic.spinLoopHint();
    }
    fn unlock() void {
        held.store(false, .release);
    }
};
var pending: std.ArrayList(*Thunk) = .empty;
var is_ending = false;

/// The app is ending: `done`s that `flush` runs only free their job.
pub fn ending() bool {
    return is_ending;
}

/// Runs, on the main thread as the app ends (its windows closed, `drain`
/// done), the work posted that never ran, so each frees what it carries.
/// Its thunks stay for the platform's queue, which may still hold them.
pub fn flush() void {
    is_ending = true;
    while (true) {
        lock.lock();
        if (pending.items.len == 0) {
            pending.deinit(std.heap.c_allocator);
            pending = .empty;
            lock.unlock();
            return;
        }
        const t = pending.pop().?;
        t.flushed = true;
        lock.unlock();
        t.f(t.ctx);
    }
}
