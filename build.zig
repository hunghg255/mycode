const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const strip = b.option(bool, "strip", "Strip debug information");
    const win32_res = b.option([]const u8, "win32-res", "A compiled resource file (.res) to link on Windows");
    const exe = app(b, target, optimize, strip, win32_res);
    if (b.option(bool, "windows-gui", "A Windows app without a console") orelse false) exe.subsystem = .windows;
    b.installArtifact(exe);

    const run = b.addRunArtifact(exe);
    run.addPassthruArgs();
    b.step("run", "Run the app").dependOn(&run.step);

    const tests = b.addTest(.{ .root_module = exe.root_module });
    b.step("test", "Run the app's tests").dependOn(&b.addRunArtifact(tests).step);

    // The UI tests: the app run headless with scripts (uitest/main.zig);
    // `zig build uitest -- NAME` runs the cases whose names hold NAME.
    const uitest = b.addExecutable(.{ .name = "uitest", .root_module = b.createModule(.{
        .root_source_file = b.path("uitest/main.zig"),
        .target = b.graph.host,
    }) });
    const run_ui = b.addRunArtifact(uitest);
    run_ui.addArtifactArg(exe);
    run_ui.addPassthruArgs();
    run_ui.has_side_effects = true;
    b.step("uitest", "Run the app headless through its UI tests").dependOn(&run_ui.step);

    // Frame times against budgets (bench/main.zig), of the app built as
    // released (ReleaseSafe): `zig build bench` fails when one is over.
    const bench = b.addExecutable(.{ .name = "bench", .root_module = b.createModule(.{
        .root_source_file = b.path("bench/main.zig"),
        .target = b.graph.host,
    }) });
    const run_bench = b.addRunArtifact(bench);
    run_bench.addArtifactArg(app(b, target, .ReleaseSafe, strip, win32_res));
    run_bench.addPassthruArgs();
    run_bench.has_side_effects = true;
    b.step("bench", "Time the app's frames, headless, against budgets").dependOn(&run_bench.step);
}

/// The app, built `optimize`.
fn app(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, strip: ?bool, win32_res: ?[]const u8) *std.Build.Step.Compile {
    // The terminal and the main thread's queue are myzig's own modules: the
    // plugins' packages would bring a second copy of myzig (and of the queue,
    // whose file can't be in two modules). The watch plugin, which myzig's
    // build doesn't name, is made here from its sources, on the same ones.
    const myzig_dep = b.dependency("myzig", .{ .target = target, .optimize = optimize });
    const myzig = myzig_dep.module("myzig");
    const terminal = myzig_dep.module("terminal");
    const mainthread = myzig_dep.module("mainthread");
    const watch = b.createModule(.{
        .root_source_file = myzig_dep.path("plugins/watch/src/watch.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{ .{ .name = "myzig", .module = myzig }, .{ .name = "mainthread", .module = mainthread } },
    });
    const root = b.createModule(.{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
        // Windows keeps its debug information: it is in a .pdb beside the
        // build, the .exe only names it, and a crash then logs its stack
        // (crash-zig.log) where that file is.
        .strip = if (target.result.os.tag == .windows) false else strip,
        .imports = &.{
            .{ .name = "myzig", .module = myzig },
            .{ .name = "terminal", .module = terminal },
            .{ .name = "watch", .module = watch },
            .{ .name = "mainthread", .module = mainthread },
        },
    });
    // The Material Icon Theme's icons (icons/update.py makes material.zig).
    root.addImport("material", b.createModule(.{ .root_source_file = b.path("icons/material.zig") }));
    // The version, from build.zig.zon, for updates.
    const options = b.addOptions();
    options.addOption([]const u8, "version", @import("build.zig.zon").version);
    root.addOptions("build_options", options);
    // The logo of the welcome page.
    root.addAnonymousImport("icon_png", .{ .root_source_file = b.path("resources/icon.png") });
    if (win32_res) |res| if (target.result.os.tag == .windows) root.addObjectFile(.{ .cwd_relative = res });

    return b.addExecutable(.{ .name = "mycode", .root_module = root });
}
