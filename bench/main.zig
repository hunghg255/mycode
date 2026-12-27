//! The benchmark (`zig build bench`): the app, built as released
//! (ReleaseSafe), run headless on large files with scripts, each frame's
//! wall time written by myzig (`--myzig-times`) and held against a budget.
//! It fails when a measure is over its budget, so that MyCode does not get
//! slower a release at a time without anyone seeing it.
//!
//! A frame here is what the app does for one: the view built, laid out and
//! painted into instances. Presenting them on the GPU is not in it.
//!
//! Each budget says where its number comes from. Measured on another
//! machine, or with other sample files, they may need measuring again.
const std = @import("std");
const Dir = std.Io.Dir;

/// One frame at 60 Hz, ms: what a first frame of something new (a file
/// opened, a jump far into it) may take before it reads as a stall.
const frame_60hz = 1000.0 / 60.0;
/// One frame at 120 Hz, ms: scrolling and typing are done within it, with
/// room for the input and presenting the frame.
const frame_120hz = 1000.0 / 120.0;

/// The app's first frame with a folder and an 80 000-line file kept open
/// from the last run, ms. Taken from measuring: 13 ms in a Linux
/// container, rounded up to two frames at 60 Hz.
const budget_first_frame = 2 * frame_60hz;
/// The first frame after Quick Open opens an 80 000-line (4 MB) file, ms.
/// Taken from measuring: the file is read and split into lines in that
/// frame; 27 ms in a Linux container (44 before its symbols waited), rounded up to three frames at 60 Hz.
const budget_open = 3 * frame_60hz;
/// The 95th percentile of frames while the wheel scrolls that file, ms.
/// Measured: 4.5 ms in a Linux container.
const budget_scroll_p95 = frame_120hz;
/// The 95th percentile of frames while typing in it, a frame a key, ms.
/// Measured in a Linux container: 4.5 ms, and 5.3 ms in a Git repository
/// with the gutter's marks; 29 and 40 ms before the marks, the symbols and
/// the conflicts waited for a pause in typing (`Doc.settled`).
const budget_type_p95 = frame_120hz;
/// The slowest frame of jumps to far lines of it (`:line` in Quick Open),
/// highlighting caught up a frame's share at a time, ms. Taken from
/// measuring: 9 ms in a Linux container since states are found without
/// the words' colors (myzig's `lineState`); 22 ms before.
const budget_jump_max = frame_60hz;
/// The 95th percentile of frames while the wheel scrolls the Markdown
/// preview of a 6 000-line document, ms. Measured: under 1 ms.
const budget_preview_p95 = frame_120hz;

const Stat = enum { max, p95 };

const Measure = struct {
    name: []const u8,
    /// The frames of the steps that start with this (`""`: those before
    /// the script, the app's first).
    step: []const u8,
    stat: Stat,
    budget: f64,
};

const Run = struct {
    name: []const u8,
    /// What the folder holds: a sample's name (`samples`) a file.
    files: []const []const u8,
    /// Opened at start, as kept from the last run (`state-zig.json`).
    restore: ?[]const u8 = null,
    /// The folder made a Git repository with its files committed: the
    /// editor's gutter then marks what changed against them.
    git: bool = false,
    script: []const u8,
    measures: []const Measure,
};

const wheel10 = "wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;wheel:-4;";
const wheel30 = wheel10 ++ wheel10 ++ wheel10;

const runs = [_]Run{
    .{
        .name = "80 000 lines of TypeScript",
        .files = &.{"big.ts"},
        .script = "frames:3;shortcut:ctrl+p;type:big.ts;key:enter;frames:10;move:760,420;" ++ wheel30 ++
            "type:const typed = 'a line typed a key a frame';frames:3",
        .measures = &.{
            .{ .name = "open, first frame", .step = "key:enter", .stat = .max, .budget = budget_open },
            .{ .name = "wheel, p95", .step = "wheel:", .stat = .p95, .budget = budget_scroll_p95 },
            .{ .name = "typing, p95", .step = "type:const typed", .stat = .p95, .budget = budget_type_p95 },
        },
    },
    .{
        .name = "80 000 lines in Git, typing",
        .files = &.{"big.ts"},
        .git = true,
        // `live:` lets the committed text (the gutter's base) arrive.
        .script = "frames:3;shortcut:ctrl+p;type:big.ts;key:enter;frames:3;live:1;frames:3;type:const typed = 'a line typed a key a frame';frames:3",
        .measures = &.{
            .{ .name = "typing, p95", .step = "type:const typed", .stat = .p95, .budget = budget_type_p95 },
        },
    },
    .{
        .name = "80 000 lines, kept open",
        .files = &.{"big.ts"},
        .restore = "big.ts",
        .script = "frames:3",
        .measures = &.{
            .{ .name = "the app's first frame", .step = "", .stat = .max, .budget = budget_first_frame },
        },
    },
    .{
        .name = "80 000 lines, far jumps",
        .files = &.{"big.ts"},
        // Opened from the Explorer: its Enter is not one of the jumps'.
        .script = "frames:3;click:big.ts;frames:10;" ++
            "shortcut:ctrl+p;type::61000;key:enter;shortcut:ctrl+p;type::12000;key:enter;" ++
            "shortcut:ctrl+p;type::79000;key:enter;shortcut:ctrl+p;type::33000;key:enter;" ++
            "shortcut:ctrl+p;type::47000;key:enter;shortcut:ctrl+p;type::5000;key:enter;frames:3",
        .measures = &.{
            .{ .name = "jumps, slowest frame", .step = "key:enter", .stat = .max, .budget = budget_jump_max },
        },
    },
    .{
        .name = "Markdown preview, 6 000 lines",
        .files = &.{"big.md"},
        .script = "frames:3;shortcut:ctrl+p;type:big.md;key:enter;frames:10;click:Preview;frames:10;move:760,420;" ++ wheel30,
        .measures = &.{
            .{ .name = "wheel, p95", .step = "wheel:", .stat = .p95, .budget = budget_preview_p95 },
        },
    },
};

/// The sample files, made in the folder.
fn sample(gpa: std.mem.Allocator, name: []const u8) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(gpa);
    if (std.mem.eql(u8, name, "big.ts")) {
        for (0..80_000) |i| switch (i % 8) {
            0 => try out.print(gpa, "/** Handles request {d}: a comment in a block. */\n", .{i}),
            1 => try out.print(gpa, "export async function handler{d}(req: Request, res: Response): Promise<void> {{\n", .{i}),
            2 => try out.print(gpa, "    const name = `user-${{req.params.id}}-{d}`; // the key\n", .{i}),
            3 => try out.print(gpa, "    if (name.length > {d} && !res.headersSent) return res.status(404).json({{ error: \"none\" }});\n", .{i % 97}),
            4 => try out.print(gpa, "    await db.save({{ id: {d}, name, at: new Date(), tags: ['a', 'b'] }});\n", .{i}),
            5 => try out.appendSlice(gpa, "    /* a comment\n"),
            6 => try out.appendSlice(gpa, "       going on */ res.end();\n"),
            else => try out.appendSlice(gpa, "}\n"),
        };
    } else if (std.mem.eql(u8, name, "big.md")) {
        for (0..400) |i| {
            try out.print(gpa, "## Section {d}\n\nA paragraph with **bold**, `code` and a [link](https://example.com/{d}) that wraps across the width of the preview, as prose does.\n\n", .{ i, i });
            try out.print(gpa, "- an item\n- another, with *emphasis*\n  - nested {d}\n\n| Column | Value |\n|---|---|\n| a | {d} |\n| b | {d} |\n\n```zig\nconst x: u32 = {d};\n```\n\n", .{ i, i, i * 2, i });
        }
    } else return error.UnknownSample;
    return out.toOwnedSlice(gpa);
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 2) {
        std.debug.print("usage: bench <mycode> [name filter]\n", .{});
        return error.Usage;
    }
    const exe = try Dir.cwd().realPathFileAlloc(io, args[1], init.arena.allocator());
    const filter = if (args.len > 2) args[2] else "";
    const tmp = init.environ_map.get("TEMP") orelse init.environ_map.get("TMPDIR") orelse "/tmp";
    const work = try std.fs.path.join(init.arena.allocator(), &.{ tmp, "mycode-bench" });
    Dir.cwd().deleteTree(io, work) catch {};
    defer Dir.cwd().deleteTree(io, work) catch {};

    std.debug.print("{s:<48} {s:>9} {s:>9}\n", .{ "measure", "ms", "budget" });
    var over: usize = 0;
    for (runs, 0..) |run, ri| {
        if (std.mem.indexOf(u8, run.name, filter) == null) continue;
        var name_buf: [16]u8 = undefined;
        const dir = try std.fs.path.join(gpa, &.{ work, try std.fmt.bufPrint(&name_buf, "run{d}", .{ri}) });
        defer gpa.free(dir);
        const rows = try runOnce(gpa, io, init.environ_map, exe, dir, run);
        defer gpa.free(rows.text);
        defer gpa.free(rows.items);
        for (run.measures) |m| {
            const v = measure(gpa, rows.items, m) orelse {
                std.debug.print("{s}: {s}: no frames\n", .{ run.name, m.name });
                over += 1;
                continue;
            };
            const ok = v <= m.budget;
            if (!ok) over += 1;
            var label_buf: [128]u8 = undefined;
            const label = std.fmt.bufPrint(&label_buf, "{s}: {s}", .{ run.name, m.name }) catch m.name;
            std.debug.print("{s:<48} {d:>9.2} {d:>9.1}  {s}\n", .{ label, v, m.budget, if (ok) "ok" else "OVER" });
        }
    }
    if (over > 0) {
        std.debug.print("{d} over budget\n", .{over});
        std.process.exit(1);
    }
}

const Row = struct { step: []const u8, ms: f64 };
const Rows = struct { text: []u8, items: []Row };

fn runOnce(gpa: std.mem.Allocator, io: std.Io, env_in: *const std.process.Environ.Map, exe: []const u8, dir: []const u8, run: Run) !Rows {
    const folder = try std.fs.path.join(gpa, &.{ dir, "project" });
    defer gpa.free(folder);
    const data = try std.fs.path.join(gpa, &.{ dir, "data" });
    defer gpa.free(data);
    try Dir.cwd().createDirPath(io, folder);
    try Dir.cwd().createDirPath(io, data);
    for (run.files) |f| {
        const bytes = try sample(gpa, f);
        defer gpa.free(bytes);
        const p = try std.fs.path.join(gpa, &.{ folder, f });
        defer gpa.free(p);
        try Dir.cwd().writeFile(io, .{ .sub_path = p, .data = bytes });
    }
    try writeIn(gpa, io, data, "settings.json", "{}");
    if (run.git) {
        const steps = [_][]const []const u8{
            &.{ "git", "init", "-q" },
            &.{ "git", "add", "." },
            &.{ "git", "-c", "user.name=bench", "-c", "user.email=bench@localhost", "commit", "-qm", "files" },
        };
        for (steps) |argv| {
            const g = try std.process.run(gpa, io, .{ .argv = argv, .cwd = .{ .path = folder } });
            gpa.free(g.stdout);
            gpa.free(g.stderr);
        }
    }
    if (run.restore) |f| {
        // The state the last run left: the folder, with the file open.
        const file = try std.fs.path.join(gpa, &.{ folder, f });
        defer gpa.free(file);
        const state = try std.fmt.allocPrint(gpa, "{f}", .{std.json.fmt(.{
            .projects = .{folder},
            .sessions = .{.{ .path = folder, .columns = .{.{ .tabs = .{.{ .path = file }} }} }},
        }, .{})});
        defer gpa.free(state);
        try writeIn(gpa, io, data, "state-zig.json", state);
    }
    const times = try std.fs.path.join(gpa, &.{ dir, "times.tsv" });
    defer gpa.free(times);
    const shot = try std.fs.path.join(gpa, &.{ dir, "shot.png" });
    defer gpa.free(shot);

    var env = try env_in.clone(gpa);
    defer env.deinit();
    try env.put("MYCODE_DATA_DIR", data);
    const a_times = try std.fmt.allocPrint(gpa, "--myzig-times={s}", .{times});
    defer gpa.free(a_times);
    const a_shot = try std.fmt.allocPrint(gpa, "--myzig-snapshot={s}", .{shot});
    defer gpa.free(a_shot);
    const a_script = try std.fmt.allocPrint(gpa, "--myzig-script={s}", .{run.script});
    defer gpa.free(a_script);
    const argv: []const []const u8 = if (run.restore != null)
        &.{ exe, a_shot, a_script, a_times, "--myzig-dark" }
    else
        &.{ exe, folder, a_shot, a_script, a_times, "--myzig-dark" };
    const r = try std.process.run(gpa, io, .{
        .argv = argv,
        .environ_map = &env,
        .stdout_limit = .limited(16 << 20),
        .stderr_limit = .limited(16 << 20),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(180), .clock = .awake } },
    });
    defer gpa.free(r.stdout);
    defer gpa.free(r.stderr);
    if (!r.term.success()) {
        std.debug.print("{s}: the app failed:\n{s}\n", .{ run.name, r.stderr });
        return error.AppFailed;
    }
    const text = try Dir.cwd().readFileAlloc(io, times, gpa, .limited(64 << 20));
    errdefer gpa.free(text);
    var rows: std.ArrayList(Row) = .empty;
    errdefer rows.deinit(gpa);
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        const tab = std.mem.lastIndexOfScalar(u8, line, '\t') orelse continue;
        const ms = std.fmt.parseFloat(f64, line[tab + 1 ..]) catch continue;
        try rows.append(gpa, .{ .step = line[0..tab], .ms = ms });
    }
    return .{ .text = text, .items = try rows.toOwnedSlice(gpa) };
}

fn writeIn(gpa: std.mem.Allocator, io: std.Io, dir: []const u8, name: []const u8, data: []const u8) !void {
    const p = try std.fs.path.join(gpa, &.{ dir, name });
    defer gpa.free(p);
    try Dir.cwd().writeFile(io, .{ .sub_path = p, .data = data });
}

/// The measure's statistic of the frames of its steps; null when none ran.
fn measure(gpa: std.mem.Allocator, rows: []const Row, m: Measure) ?f64 {
    var xs: std.ArrayList(f64) = .empty;
    defer xs.deinit(gpa);
    for (rows) |r| {
        const hit = if (m.step.len == 0) r.step.len == 0 else std.mem.startsWith(u8, r.step, m.step);
        if (hit) xs.append(gpa, r.ms) catch return null;
    }
    if (xs.items.len == 0) return null;
    std.mem.sort(f64, xs.items, {}, std.sort.asc(f64));
    return switch (m.stat) {
        .max => xs.items[xs.items.len - 1],
        .p95 => xs.items[@min(xs.items.len - 1, xs.items.len * 95 / 100)],
    };
}
