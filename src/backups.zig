//! Copies of unsaved files, so that a crash, a forced quit or a power cut
//! loses no edit: each file with unsaved changes writes them to a copy in
//! `<data>/Recovery/editors` (myzig's `recovery.Store`), and the next
//! launch opens them again, unsaved, in their tabs. Saving, reloading or
//! closing a file removes its copy. As Winc does, a copy is written a
//! while after the first change it lacks, typing or not, and later for a
//! larger file: writing it is a copy of the whole text on the main thread.
const std = @import("std");
const myzig = @import("myzig");
const recovery = myzig.recovery;
const Doc = @import("doc.zig").Doc;

/// Main thread only; null when not kept (headless runs on the user's own
/// data, or a data folder that can't be written).
var store: ?recovery.Store = null;

pub fn start(gpa: std.mem.Allocator, io: std.Io, data: []const u8) void {
    store = recovery.Store.init(gpa, io, data, "editors") catch null;
}

/// Removes this session's copies left (none, after a quit that asked about
/// every unsaved file) and unlocks it.
pub fn stop() void {
    if (store) |*s| s.deinit();
    store = null;
}

/// How long after the first change a copy lacks it is written: 1 s up to
/// 4 MB, a second more for each 8 MB past it, 30 s at most.
pub fn delay(len: usize) f64 {
    const big: usize = 4 << 20;
    if (len <= big) return 1;
    const extra: f64 = @floatFromInt(std.math.divCeil(usize, len - big, 8 << 20) catch 0);
    return @min(1 + extra, 30);
}

/// Keeps `d`'s copy current; returns the seconds until it should be
/// looked at again (a frame then), or null.
pub fn tick(d: *Doc, now: f64) ?f64 {
    const s = if (store) |*st| st else return null;
    if (!d.dirty() or d.binary) {
        forget(d);
        return null;
    }
    const v = d.editor.area.doc.version;
    if (d.backup_written and d.backup_version == v) return null;
    if (d.backup_since == null) d.backup_since = now;
    const left = d.backup_since.? + delay(d.editor.area.doc.len()) - now;
    if (left > 0) return left;
    d.backup_since = null;
    if (!d.backup_written) recovery.randomName(s.io, &d.backup_id);
    const bytes = d.text();
    defer d.gpa.free(bytes);
    s.save(.{
        .id = &d.backup_id,
        .path = d.path,
        .name = if (d.path.len == 0) d.name() else "",
        .stamp = .{ .mtime = d.mtime },
    }, bytes) catch return null;
    d.backup_written = true;
    d.backup_version = v;
    return null;
}

/// Removes `d`'s copy: saved, reloaded, or closed (its tab asked first).
pub fn forget(d: *Doc) void {
    d.backup_since = null;
    if (!d.backup_written) return;
    d.backup_written = false;
    if (store) |*s| s.remove(&d.backup_id);
}

/// What `restore` opens a copy in.
pub const Opener = struct {
    ctx: *anyopaque,
    /// The file at `path` in its project's editor (the active one when
    /// none holds it), or a new untitled file for an empty `path`.
    open: *const fn (ctx: *anyopaque, path: []const u8) ?*Doc,
};

/// Opens the copies a crashed (or killed) instance left, each in its tab
/// with its unsaved text; returns how many.
pub fn restore(opener: Opener) usize {
    const s = if (store) |*st| st else return 0;
    const orphans = s.claim() catch return 0;
    defer recovery.freeOrphans(s.gpa, orphans);
    const done = s.gpa.alloc(bool, orphans.len) catch {
        s.release(orphans, &.{});
        return 0;
    };
    defer s.gpa.free(done);
    @memset(done, false);
    var n: usize = 0;
    for (orphans, done) |o, *ok| {
        const d = opener.open(opener.ctx, o.entry.path) orelse opener.open(opener.ctx, "") orelse continue;
        if (d.binary) continue;
        // A step of undo, unsaved: the file as it was is one undo away.
        d.editor.area.setText(o.bytes);
        ok.* = true;
        n += 1;
    }
    s.release(orphans, done);
    return n;
}

test delay {
    try std.testing.expectEqual(@as(f64, 1), delay(100));
    try std.testing.expectEqual(@as(f64, 1), delay(4 << 20));
    try std.testing.expectEqual(@as(f64, 2), delay((4 << 20) + 1));
    try std.testing.expectEqual(@as(f64, 3), delay(20 << 20));
    try std.testing.expectEqual(@as(f64, 30), delay(1 << 30));
}
