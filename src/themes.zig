//! MyCode's themes: MyCode, The Matrix and Claude, as theme.go has them,
//! and open-source palettes, each light and dark but those always dark.
const std = @import("std");
const myzig = @import("myzig");
const ui = myzig.ui;

/// What the workbench paints beyond myzig's theme.
pub const Palette = struct {
    dark: bool,
    mono: bool = false,
    editor: u24,
    chrome: u24,
    panel: u24,
    border: u24,
    text: u24,
    muted: u24,
    faint: u24,
    accent: u24,
    fill: u24,
    fill_text: u24,
    surface: u24,
    surface_hover: u24,
    danger: u24,
    modified: u24,
    added: u24,
    changed: u24,
    removed: u24,
    keyword: u24,
    type: u24,
    function: u24,
    string: u24,
    number: u24,
    comment: u24,

    pub fn color(_: Palette, v: u24) ui.Color {
        return .hex(v);
    }
};

const mycode_dark: Palette = .{ .dark = true, .editor = 0x18181d, .chrome = 0x131317, .panel = 0x151519, .border = 0x26262e, .text = 0xd6d6de, .muted = 0x8c8c99, .faint = 0x666672, .accent = 0x8b7cf6, .fill = 0x7260e3, .fill_text = 0xffffff, .surface = 0x202027, .surface_hover = 0x272730, .danger = 0xf0718b, .modified = 0xe8b86d, .added = 0x4fa86d, .changed = 0x5a8ee0, .removed = 0xe0607e, .keyword = 0xb99cf7, .type = 0x7dcfe0, .function = 0x8fb4ff, .string = 0xa9d48f, .number = 0xf2a679, .comment = 0x747481 };
const mycode_light: Palette = .{ .dark = false, .editor = 0xfcfcfd, .chrome = 0xf4f4f7, .panel = 0xf8f8fa, .border = 0xe4e4ea, .text = 0x2a2a33, .muted = 0x6c6c79, .faint = 0x8e8e9a, .accent = 0x6d5bd0, .fill = 0x6d5bd0, .fill_text = 0xffffff, .surface = 0xffffff, .surface_hover = 0xf2f2f6, .danger = 0xd0365a, .modified = 0xc4862a, .added = 0x3fa363, .changed = 0x4a7fd4, .removed = 0xd6456a, .keyword = 0x7c3bd6, .type = 0x0b7c99, .function = 0x2a5bd7, .string = 0x3d8a28, .number = 0xc2571a, .comment = 0x868692 };
const matrix: Palette = .{ .dark = true, .mono = true, .editor = 0x050a06, .chrome = 0x020503, .panel = 0x040806, .border = 0x0f2a16, .text = 0x4af07a, .muted = 0x2a9d4c, .faint = 0x1a5c2e, .accent = 0x00ff41, .fill = 0x00d43a, .fill_text = 0x000000, .surface = 0x08140b, .surface_hover = 0x0c1d10, .danger = 0xff4a5a, .modified = 0xd9b44a, .added = 0x00d43a, .changed = 0x3fd0b0, .removed = 0xe0505e, .keyword = 0xb6ffc8, .type = 0x00ff9c, .function = 0x66ff8a, .string = 0x8fd94a, .number = 0xc8ff5a, .comment = 0x1f7a3a };
const claude_dark: Palette = .{ .dark = true, .editor = 0x1f1e1d, .chrome = 0x191918, .panel = 0x1c1b1a, .border = 0x2e2c2a, .text = 0xe8e6dc, .muted = 0xa39e93, .faint = 0x75716a, .accent = 0xd97757, .fill = 0xb8573a, .fill_text = 0xffffff, .surface = 0x262523, .surface_hover = 0x2d2b29, .danger = 0xe8705f, .modified = 0xe3b25f, .added = 0x7ba05b, .changed = 0x6a9bcc, .removed = 0xd9634f, .keyword = 0xd97757, .type = 0x7fbfb3, .function = 0x8fb6dd, .string = 0xb3c98a, .number = 0xd4a27f, .comment = 0x7d786f };
const claude_light: Palette = .{ .dark = false, .editor = 0xfaf9f5, .chrome = 0xf0eee6, .panel = 0xf5f4ee, .border = 0xe3dfd3, .text = 0x141413, .muted = 0x6b675f, .faint = 0x938d82, .accent = 0xc96442, .fill = 0xb8573a, .fill_text = 0xffffff, .surface = 0xffffff, .surface_hover = 0xf5f3ec, .danger = 0xbf4d3a, .modified = 0xb5791f, .added = 0x5e8a3a, .changed = 0x4a7fb5, .removed = 0xc4513c, .keyword = 0xb8573a, .type = 0x2f8378, .function = 0x3b6ea8, .string = 0x5e8a3a, .number = 0xa85a1f, .comment = 0x938d82 };
// Open-source palettes, as their authors publish them for editors.
const catppuccin_dark: Palette = .{ .dark = true, .editor = 0x1e1e2e, .chrome = 0x11111b, .panel = 0x181825, .border = 0x313244, .text = 0xcdd6f4, .muted = 0xa6adc8, .faint = 0x7f849c, .accent = 0xcba6f7, .fill = 0xcba6f7, .fill_text = 0x11111b, .surface = 0x252536, .surface_hover = 0x313244, .danger = 0xf38ba8, .modified = 0xf9e2af, .added = 0xa6e3a1, .changed = 0x89b4fa, .removed = 0xf38ba8, .keyword = 0xcba6f7, .type = 0xf9e2af, .function = 0x89b4fa, .string = 0xa6e3a1, .number = 0xfab387, .comment = 0x9399b2 };
const catppuccin_light: Palette = .{ .dark = false, .editor = 0xeff1f5, .chrome = 0xdce0e8, .panel = 0xe6e9ef, .border = 0xccd0da, .text = 0x4c4f69, .muted = 0x6c6f85, .faint = 0x8c8fa1, .accent = 0x8839ef, .fill = 0x8839ef, .fill_text = 0xeff1f5, .surface = 0xf5f6f9, .surface_hover = 0xe6e9ef, .danger = 0xd20f39, .modified = 0xdf8e1d, .added = 0x40a02b, .changed = 0x1e66f5, .removed = 0xd20f39, .keyword = 0x8839ef, .type = 0xdf8e1d, .function = 0x1e66f5, .string = 0x40a02b, .number = 0xfe640b, .comment = 0x7c7f93 };
const dracula: Palette = .{ .dark = true, .editor = 0x282a36, .chrome = 0x21222c, .panel = 0x21222c, .border = 0x343746, .text = 0xf8f8f2, .muted = 0xa7abbe, .faint = 0x6272a4, .accent = 0xbd93f9, .fill = 0xbd93f9, .fill_text = 0x191a21, .surface = 0x2e303e, .surface_hover = 0x44475a, .danger = 0xff5555, .modified = 0xffb86c, .added = 0x50fa7b, .changed = 0x8be9fd, .removed = 0xff5555, .keyword = 0xff79c6, .type = 0x8be9fd, .function = 0x50fa7b, .string = 0xf1fa8c, .number = 0xbd93f9, .comment = 0x6272a4 };
const everforest_dark: Palette = .{ .dark = true, .editor = 0x2d353b, .chrome = 0x232a2e, .panel = 0x272e33, .border = 0x3d484d, .text = 0xd3c6aa, .muted = 0x9da9a0, .faint = 0x7a8478, .accent = 0xa7c080, .fill = 0xa7c080, .fill_text = 0x2d353b, .surface = 0x343f44, .surface_hover = 0x3d484d, .danger = 0xe67e80, .modified = 0xdbbc7f, .added = 0xa7c080, .changed = 0x7fbbb3, .removed = 0xe67e80, .keyword = 0xe67e80, .type = 0xdbbc7f, .function = 0xa7c080, .string = 0x83c092, .number = 0xd699b6, .comment = 0x859289 };
const everforest_light: Palette = .{ .dark = false, .editor = 0xfdf6e3, .chrome = 0xefebd4, .panel = 0xf4f0d9, .border = 0xe6e2cc, .text = 0x5c6a72, .muted = 0x829181, .faint = 0xa6b0a0, .accent = 0x8da101, .fill = 0x8da101, .fill_text = 0xfdf6e3, .surface = 0xfffbef, .surface_hover = 0xe6e2cc, .danger = 0xf85552, .modified = 0xdfa000, .added = 0x8da101, .changed = 0x3a94c5, .removed = 0xf85552, .keyword = 0xf85552, .type = 0xdfa000, .function = 0x8da101, .string = 0x35a77c, .number = 0xdf69ba, .comment = 0x939f91 };
const github_dark: Palette = .{ .dark = true, .editor = 0x0d1117, .chrome = 0x010409, .panel = 0x090c10, .border = 0x30363d, .text = 0xe6edf3, .muted = 0x8d96a0, .faint = 0x6e7681, .accent = 0x2f81f7, .fill = 0x1f6feb, .fill_text = 0xffffff, .surface = 0x161b22, .surface_hover = 0x1f2630, .danger = 0xf85149, .modified = 0xd29922, .added = 0x3fb950, .changed = 0x2f81f7, .removed = 0xf85149, .keyword = 0xff7b72, .type = 0xffa657, .function = 0xd2a8ff, .string = 0xa5d6ff, .number = 0x79c0ff, .comment = 0x8b949e };
const github_light: Palette = .{ .dark = false, .editor = 0xffffff, .chrome = 0xf6f8fa, .panel = 0xf6f8fa, .border = 0xd0d7de, .text = 0x1f2328, .muted = 0x59636e, .faint = 0x818b98, .accent = 0x0969da, .fill = 0x0969da, .fill_text = 0xffffff, .surface = 0xffffff, .surface_hover = 0xf3f4f6, .danger = 0xcf222e, .modified = 0x9a6700, .added = 0x1a7f37, .changed = 0x0969da, .removed = 0xcf222e, .keyword = 0xcf222e, .type = 0x953800, .function = 0x8250df, .string = 0x0a3069, .number = 0x0550ae, .comment = 0x6e7781 };
const gruvbox_dark: Palette = .{ .dark = true, .editor = 0x282828, .chrome = 0x1d2021, .panel = 0x242424, .border = 0x3c3836, .text = 0xebdbb2, .muted = 0xa89984, .faint = 0x7c6f64, .accent = 0xfabd2f, .fill = 0xd79921, .fill_text = 0x1d2021, .surface = 0x32302f, .surface_hover = 0x3c3836, .danger = 0xfb4934, .modified = 0xfabd2f, .added = 0xb8bb26, .changed = 0x83a598, .removed = 0xfb4934, .keyword = 0xfb4934, .type = 0xfabd2f, .function = 0x8ec07c, .string = 0xb8bb26, .number = 0xd3869b, .comment = 0x928374 };
const gruvbox_light: Palette = .{ .dark = false, .editor = 0xfbf1c7, .chrome = 0xf2e5bc, .panel = 0xf6ecc3, .border = 0xebdbb2, .text = 0x3c3836, .muted = 0x7c6f64, .faint = 0xa89984, .accent = 0xaf3a03, .fill = 0xb57614, .fill_text = 0xfbf1c7, .surface = 0xf9f5d7, .surface_hover = 0xebdbb2, .danger = 0x9d0006, .modified = 0xb57614, .added = 0x79740e, .changed = 0x076678, .removed = 0x9d0006, .keyword = 0x9d0006, .type = 0xb57614, .function = 0x427b58, .string = 0x79740e, .number = 0x8f3f71, .comment = 0x928374 };
const nord_dark: Palette = .{ .dark = true, .editor = 0x2e3440, .chrome = 0x272c36, .panel = 0x2b303b, .border = 0x3b4252, .text = 0xd8dee9, .muted = 0x9099ab, .faint = 0x616e88, .accent = 0x88c0d0, .fill = 0x5e81ac, .fill_text = 0xeceff4, .surface = 0x3b4252, .surface_hover = 0x434c5e, .danger = 0xbf616a, .modified = 0xebcb8b, .added = 0xa3be8c, .changed = 0x81a1c1, .removed = 0xbf616a, .keyword = 0x81a1c1, .type = 0x8fbcbb, .function = 0x88c0d0, .string = 0xa3be8c, .number = 0xb48ead, .comment = 0x616e88 };
const nord_light: Palette = .{ .dark = false, .editor = 0xeceff4, .chrome = 0xe5e9f0, .panel = 0xe8ecf1, .border = 0xd8dee9, .text = 0x2e3440, .muted = 0x4c566a, .faint = 0x7b88a1, .accent = 0x5e81ac, .fill = 0x5e81ac, .fill_text = 0xeceff4, .surface = 0xf5f7fa, .surface_hover = 0xd8dee9, .danger = 0xbf616a, .modified = 0xb38427, .added = 0x6a8a4f, .changed = 0x5e81ac, .removed = 0xbf616a, .keyword = 0x5e81ac, .type = 0x4f8b8a, .function = 0x3f7f96, .string = 0x6a8a4f, .number = 0x9a6d93, .comment = 0x7b88a1 };
const one_dark: Palette = .{ .dark = true, .editor = 0x282c34, .chrome = 0x21252b, .panel = 0x21252b, .border = 0x3e4451, .text = 0xabb2bf, .muted = 0x7f848e, .faint = 0x5c6370, .accent = 0x61afef, .fill = 0x4d78cc, .fill_text = 0xffffff, .surface = 0x2c313a, .surface_hover = 0x333842, .danger = 0xe06c75, .modified = 0xe5c07b, .added = 0x98c379, .changed = 0x61afef, .removed = 0xe06c75, .keyword = 0xc678dd, .type = 0xe5c07b, .function = 0x61afef, .string = 0x98c379, .number = 0xd19a66, .comment = 0x7f848e };
const one_light: Palette = .{ .dark = false, .editor = 0xfafafa, .chrome = 0xeaeaeb, .panel = 0xf0f0f1, .border = 0xdbdbdc, .text = 0x383a42, .muted = 0x696c77, .faint = 0xa0a1a7, .accent = 0x4078f2, .fill = 0x4078f2, .fill_text = 0xffffff, .surface = 0xffffff, .surface_hover = 0xe5e5e6, .danger = 0xe45649, .modified = 0xc18401, .added = 0x50a14f, .changed = 0x4078f2, .removed = 0xe45649, .keyword = 0xa626a4, .type = 0xc18401, .function = 0x4078f2, .string = 0x50a14f, .number = 0x986801, .comment = 0xa0a1a7 };
const rose_pine_dark: Palette = .{ .dark = true, .editor = 0x191724, .chrome = 0x1f1d2e, .panel = 0x1c1a29, .border = 0x26233a, .text = 0xe0def4, .muted = 0x908caa, .faint = 0x6e6a86, .accent = 0xebbcba, .fill = 0xc4a7e7, .fill_text = 0x191724, .surface = 0x26233a, .surface_hover = 0x403d52, .danger = 0xeb6f92, .modified = 0xf6c177, .added = 0x9ccfd8, .changed = 0xebbcba, .removed = 0xeb6f92, .keyword = 0x31748f, .type = 0x9ccfd8, .function = 0xebbcba, .string = 0xf6c177, .number = 0xc4a7e7, .comment = 0x6e6a86 };
const rose_pine_light: Palette = .{ .dark = false, .editor = 0xfaf4ed, .chrome = 0xf2e9e1, .panel = 0xf4ede8, .border = 0xdfdad9, .text = 0x575279, .muted = 0x797593, .faint = 0x9893a5, .accent = 0xd7827e, .fill = 0x907aa9, .fill_text = 0xfaf4ed, .surface = 0xfffaf3, .surface_hover = 0xf2e9e1, .danger = 0xb4637a, .modified = 0xea9d34, .added = 0x56949f, .changed = 0xd7827e, .removed = 0xb4637a, .keyword = 0x286983, .type = 0x56949f, .function = 0xd7827e, .string = 0xea9d34, .number = 0x907aa9, .comment = 0x9893a5 };
const solarized_dark: Palette = .{ .dark = true, .editor = 0x002b36, .chrome = 0x00212b, .panel = 0x00252f, .border = 0x0b4452, .text = 0x93a1a1, .muted = 0x839496, .faint = 0x586e75, .accent = 0x268bd2, .fill = 0x268bd2, .fill_text = 0xfdf6e3, .surface = 0x073642, .surface_hover = 0x0a4351, .danger = 0xdc322f, .modified = 0xb58900, .added = 0x859900, .changed = 0x268bd2, .removed = 0xdc322f, .keyword = 0x859900, .type = 0xb58900, .function = 0x268bd2, .string = 0x2aa198, .number = 0xd33682, .comment = 0x586e75 };
const solarized_light: Palette = .{ .dark = false, .editor = 0xfdf6e3, .chrome = 0xeee8d5, .panel = 0xf5efdc, .border = 0xe0dac6, .text = 0x586e75, .muted = 0x657b83, .faint = 0x93a1a1, .accent = 0x268bd2, .fill = 0x268bd2, .fill_text = 0xfdf6e3, .surface = 0xfffbee, .surface_hover = 0xeee8d5, .danger = 0xdc322f, .modified = 0xb58900, .added = 0x859900, .changed = 0x268bd2, .removed = 0xdc322f, .keyword = 0x859900, .type = 0xb58900, .function = 0x268bd2, .string = 0x2aa198, .number = 0xd33682, .comment = 0x93a1a1 };
const tokyo_night_dark: Palette = .{ .dark = true, .editor = 0x1a1b26, .chrome = 0x16161e, .panel = 0x16161e, .border = 0x292e42, .text = 0xc0caf5, .muted = 0x787c99, .faint = 0x565f89, .accent = 0x7aa2f7, .fill = 0x3d59a1, .fill_text = 0xffffff, .surface = 0x1f2335, .surface_hover = 0x292e42, .danger = 0xf7768e, .modified = 0xe0af68, .added = 0x9ece6a, .changed = 0x7aa2f7, .removed = 0xf7768e, .keyword = 0xbb9af7, .type = 0x2ac3de, .function = 0x7aa2f7, .string = 0x9ece6a, .number = 0xff9e64, .comment = 0x565f89 };
const tokyo_night_light: Palette = .{ .dark = false, .editor = 0xe1e2e7, .chrome = 0xd0d5e3, .panel = 0xd6d8df, .border = 0xc4c8da, .text = 0x3760bf, .muted = 0x6172b0, .faint = 0x848cb5, .accent = 0x2e7de9, .fill = 0x2e7de9, .fill_text = 0xffffff, .surface = 0xe9e9ed, .surface_hover = 0xc4c8da, .danger = 0xf52a65, .modified = 0x8c6c3e, .added = 0x587539, .changed = 0x2e7de9, .removed = 0xf52a65, .keyword = 0x9854f1, .type = 0x188092, .function = 0x2e7de9, .string = 0x587539, .number = 0xb15c00, .comment = 0x848cb5 };

pub const Theme = struct {
    /// `settings.theme`.
    name: []const u8,
    title: []const u8,
    dark: *const Palette,
    /// Null for a theme that is always dark.
    light: ?*const Palette,
};

/// Every theme, in the order the menus list them.
pub const list = [_]Theme{
    .{ .name = "", .title = "MyCode", .dark = &mycode_dark, .light = &mycode_light },
    .{ .name = "matrix", .title = "The Matrix", .dark = &matrix, .light = null },
    .{ .name = "claude", .title = "Claude", .dark = &claude_dark, .light = &claude_light },
    .{ .name = "catppuccin", .title = "Catppuccin", .dark = &catppuccin_dark, .light = &catppuccin_light },
    .{ .name = "dracula", .title = "Dracula", .dark = &dracula, .light = null },
    .{ .name = "everforest", .title = "Everforest", .dark = &everforest_dark, .light = &everforest_light },
    .{ .name = "github", .title = "GitHub", .dark = &github_dark, .light = &github_light },
    .{ .name = "gruvbox", .title = "Gruvbox", .dark = &gruvbox_dark, .light = &gruvbox_light },
    .{ .name = "nord", .title = "Nord", .dark = &nord_dark, .light = &nord_light },
    .{ .name = "one", .title = "One", .dark = &one_dark, .light = &one_light },
    .{ .name = "rose-pine", .title = "Rosé Pine", .dark = &rose_pine_dark, .light = &rose_pine_light },
    .{ .name = "solarized", .title = "Solarized", .dark = &solarized_dark, .light = &solarized_light },
    .{ .name = "tokyo-night", .title = "Tokyo Night", .dark = &tokyo_night_dark, .light = &tokyo_night_light },
};

/// A theme by its `settings.theme` name; MyCode's for one it doesn't know
/// (Qoder's, which is gone, among them).
pub fn find(theme: []const u8) *const Theme {
    for (&list) |*t| if (std.mem.eql(u8, t.name, theme)) return t;
    return &list[0];
}

/// Whether a theme ignores the window's light or dark.
pub fn alwaysDark(theme: []const u8) bool {
    return find(theme).light == null;
}

/// The palette of a theme (`settings.theme`) in a light or dark window.
pub fn palette(theme: []const u8, dark: bool) *const Palette {
    const t = find(theme);
    return if (dark) t.dark else t.light orelse t.dark;
}

/// myzig's theme made from a palette, for every widget.
pub fn uiTheme(p: *const Palette, mono_font: ?[]const u8) ui.Theme {
    var th = if (p.dark) ui.Theme.dark_theme else ui.Theme.light;
    th.background = .hex(p.editor);
    th.surface = .hex(p.chrome);
    th.surface_hover = .hex(p.surface_hover);
    th.text = .hex(p.text);
    th.muted = .hex(p.muted);
    th.border = .hex(p.border);
    th.accent = .hex(p.fill);
    th.accent_hover = ui.Color.hex(p.fill).mix(.white, 0.1);
    th.accent_text = .hex(p.fill_text);
    th.danger = .hex(p.danger);
    th.success = .hex(p.added);
    th.warning = .hex(p.modified);
    th.mono_font = mono_font;
    if (p.mono) th.font = mono_font orelse "Consolas";
    return th;
}

test "every theme is found by its name, and one gone falls back to MyCode's" {
    for (&list) |*t| try std.testing.expectEqual(t, find(t.name));
    try std.testing.expectEqual(&list[0], find("qoder"));
    try std.testing.expect(alwaysDark("matrix") and alwaysDark("dracula") and !alwaysDark("nord"));
    try std.testing.expectEqual(&nord_light, palette("nord", false));
    try std.testing.expectEqual(&dracula, palette("dracula", false));
}

pub fn syntax(p: *const Palette) ui.SyntaxColors {
    return .{
        .keyword = .hex(p.keyword),
        .string = .hex(p.string),
        .number = .hex(p.number),
        .comment = .hex(p.comment),
        .function = .hex(p.function),
        .type = .hex(p.type),
        .key = .hex(p.function),
    };
}
