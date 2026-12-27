# Features

## Explorer

A lazy file tree that follows the disk, with Git-ignored files shown faint. You can create, rename, trash and reveal files
from it. In a Git work tree, a changed file shows its letter (M, A, D, U for untracked, C for a conflict) and its name in a
color, and a folder with changes inside gets a dot. While the pointer is over the sidebar, the folder's row at the top
has New File, New Folder, Refresh and Collapse Folders.

A click on the space below the files, or Escape, unselects the file or folder chosen, so new files go in the workspace's
folder. A right click there opens the workspace's menu: New File…, New Folder…, Reveal in Finder, Open in Terminal and
Paste.

## Editor

Tabs, line numbers, a highlighted caret line, and syntax highlighting for some seventy languages, markup, Markdown
and diffs. Files changed on disk reload unless you have unsaved edits.

A file clicked in the Explorer, or chosen in search's results, opens in a preview tab, its name in italics: the next
file chosen takes its place, so looking through files leaves one tab. Editing it, double-clicking it or its tab,
pressing Enter on it, or dragging it to another column keeps it open. A file already in a tab shows there. Each column
has its own preview tab, which comes back as one at the next start. A commit clicked in source control opens in the
same preview tab.

A middle click on a tab closes it, the tab shown too, as in VS Code.

⇧⌘T reopens the last tab you closed, in its column and place, with its caret and scroll position. Press it again for
the one before. Files and terminals both come back, a terminal as a new shell in the folder it started in. Opening or
closing a folder forgets the tabs closed.

### Word wrap

Long lines scroll sideways by default. **View → Word Wrap** wraps them at the edge of the editor. ⌥Z toggles wrapping
for the current tab only, until the setting changes again.

### Minimap

The minimap along the right of an editor shows the whole file, small, in its colors, with the lines changed since the
last commit along its left edge and the selection. Its slider covers the lines in view: drag it to scroll, click
elsewhere to bring it there, or turn the wheel over the minimap. A long file's minimap scrolls with the editor, as in
VS Code. Drag its left edge to make it wider or narrower. **View → Minimap** hides it in every editor, as
`editor.action.toggleMinimap` does in keybindings.json, and an editor too narrow for it has none.

### Auto save

A changed file saves:

- one second after the last edit
- when its column switches to another tab, or the keyboard moves to another column
- when the window loses focus

Closing a changed file saves it without asking. Untitled files wait for ⌘S. Turn this off from **File → Auto Save**.

Unsaved changes survive a crash. About a second after a change, MyCode writes a copy of each file with unsaved edits,
untitled files included, in `Recovery` beside `settings.json` (a few seconds for files over 4 MB). If MyCode crashes,
is killed or the computer loses power, the next start opens those files again with their edits, unsaved, and shows
**Restored unsaved changes**. Undo takes a restored file back to what is on disk. Saving, reloading or closing a file
removes its copy, and a second MyCode window leaves the other's copies alone.

### Editing

- Tab and ⇧Tab indent and outdent, using tabs or spaces to match the file.
- Enter keeps the indent, and indents one more level after an opening bracket.
- Brackets and quotes close themselves, wrap a selection, and are stepped over when typed again.
- Commands comment lines, move, copy and delete lines, and insert a line above or below.
- Home goes to the first non-blank character of the line.
- The status bar shows the file's indentation and line endings, and you can change either from there.

### Undo

Each tab keeps its own history. It covers the app's edits as well as typing, so indenting, moving lines, replacing and
reloading from disk can all be undone. Undoing back to the saved text marks the tab clean again.

### Reading aids

- Indent guides, with the caret's block drawn brighter.
- The bracket matching the one at the caret is boxed.
- Other occurrences of the word at the caret are highlighted.
- The selection has rounded corners and shows its spaces and tabs. It stays visible, dimmed, while the keyboard is
  elsewhere.
- Sticky scroll pins the lines that open the blocks in view to the top, and breadcrumbs name the blocks around the
  caret. Click either to jump there.

### Git

The gutter marks lines added, changed or removed since the last commit. A strip along the right edge shows these
changes, find matches and the caret position for the whole file.

Click a mark to see the lines as they were at HEAD, in a box under the change. From there you can revert the change,
which is a step of undo, or stage it, which puts only those lines in the index. ⌥F5 and ⇧⌥F5 go to the next and previous
change, and the **Git** menu has the same commands for the change at the caret.

The caret's line shows who changed it last, when, and the commit's summary, a moment after the caret stops. Turn this
off from **Git → Inline Blame**.

## Source control

The button beside **EXPLORER** at the top of the sidebar (⌃⇧G) switches it to the changes of the folder's Git work
tree, with a count of them. Files are grouped as merge changes, staged changes, changes and untracked files.

- The branch at the top opens **Switch Branch…**. Beside it, fetch, pull and push, which show how many commits
  they would bring down or send up; a branch with no upstream gets **Publish Branch** instead.
- Click a file, or press Enter, to see its changes with the diff focused, so its keys (`]` `[`, `.` `,`) work at once.
  Shift-click or Shift+Up/Down selects a range of files, ⌘-click (Ctrl-click on Windows and Linux) adds or removes one,
  and ⌘A selects them all. Space, and a selected row's stage, unstage and discard buttons and menu items, act on all the
  files selected; on a row not selected they act on that file alone.
- The buttons on a row open the file, discard its changes, and stage or unstage it. A group's header does the same for
  all its files. Discarding asks first, and moves untracked files to the Trash.
- Write a message and press ⌘↵ or the commit button, which says what it will do: **Commit**, **Commit All** when nothing
  is staged (MyCode asks before staging everything), or **Amend Commit**. Changed files save first. Past 50 characters
  the summary line shows its length, in a warning color past 72.
- The arrow beside the commit button has **Commit & Push**, **Amend Last Commit** (which fills in the last message) and
  **Undo Last Commit**, which takes the commit back but keeps its changes staged and its message in the box.
- The **⋯** menu by the title has the commit commands, stage, unstage and discard all, fetch, pull and push, Refresh,
  and **View as Tree**, which lists each group's files under their folders. A folder with only one folder in it shows as
  one row, as `internal/git`, and a folder's buttons stage, unstage or discard every file in it.
- A thin bar under the title moves while a Git command runs. A toast says when a commit is made, with an **Undo**
  button, and when a push or a pull is done.
- A clean work tree says so, and offers to push or pull when the branch is ahead of its upstream or behind it.
- A folder outside a repository gets an **Initialize Repository** button.

### Commits

Under the changes, **COMMITS** lists the last 50 commits of the branch, newest first, on a graph of their branches: a
branch merged in runs in a lane and color of its own beside the one it joined. Each commit shows its author's initials,
its branches and tags, and how long ago it was made. A ring marks HEAD, a small hollow dot a merge, and an arrow the
commits not pushed yet. A local branch and its remote's at the same commit share one badge, as `main ⇄ origin`; badges
that do not fit the sidebar's width fold into a count. **Show More Commits** reads 50 more. Point at a commit to see its
author, hash and every branch and tag.

The branch button in the COMMITS header, or **Show All Branches** in the **⋯** menu, shows every branch, of the remotes
too, and every tag, not only the history of the branch checked out. The button stays in the header, in the accent
color, while it is on.

Click a commit to see it in the preview tab, the keyboard staying in the list, so clicking through commits leaves one
tab; Enter, a double click or **Open Changes** in its menu keeps it in a tab of its own, focused. The tab shows its
message, author, date, hash, branches and tags at the top, then each file it changed from its first parent, as the
**Changes** tab shows them. Its menu checks it out (switching to
its branch when it has one, or detaching HEAD at it once asked), creates a branch or a tag there, copies the hash, the
message or the name of a branch or tag, and on HEAD undoes it.

### Diffs

Every file changed shows in one **Changes** tab, as source control lists them: the staged changes first, from HEAD
to the index, then the rest, from the index to the work tree. The tab shows one file at a time, under a header with
its path and the lines added and removed. Click a file in source control and the tab shows it (its staged changes or
the rest, as the row you clicked); **Open Changes** from the Explorer, a tab's menu or the **Git** menu does the same
for a file. The arrows beside the count of files, or **,** and **.**, show the previous and next file. **Show All
Files** in the layout menu puts every file in one scroll instead: as you scroll, source control chooses the file you
are reading. The diff follows a file as you type in it.

Each header shows the file's icon, its path, a badge of its state (where a renamed file came from, too), and the lines
added and removed, in numbers and in a bar of five blocks. With all files shown, click a header to fold its file; a file with
more than 2,000 changed lines starts folded. Point at a header, or choose
it, for buttons that open the file, stage or unstage it, and discard its changes. Files are read as they come near the
view, so a long list of changes opens at once.

Only three unchanged lines show around each change. The rest fold into a row that says how many lines it hides, and a
click opens it. Each run of changes starts with an `@@` header naming the lines and the block it is in, as Git writes
it. **Show Full Files** in the breadcrumbs shows every line.

Point at a run of changes, or choose a line of it, and its header offers to stage those changes alone, to unstage them
when they are staged, or to discard them. MyCode reads the index and the file again first, so it acts on them as they
are. Discarding edits an open file as a step of undo, and asks first for one that is not open. As you scroll through a
file, its header stays at the top of the view with its buttons, and a click there folds the file.

Removed and added lines show in one column, or side by side with the lines of a change across from each other. The
layout button in the breadcrumbs chooses side by side, one column, or side by side when each side has room for 80
columns, which is the default. Words that changed within a line are tinted,
and a bar along the left is brightest for the change you are on. Long lines wrap as the editor's do: **Word Wrap**
sets them all, and ⌥Z or the wrap button just the tab.

Double-click a line to open the file there. The arrows go from change to change, and the status bar counts the lines
added and removed. With the diff focused, keys work as in a pager:

| Key | Does |
| --- | --- |
| `j` `k`, ↓ ↑ | Choose the next or previous row |
| `]` `[` | Go to the next or previous change |
| `.` `,` | Go to the next or previous file |
| Space, `f`, `b`, `d`, `u` | Scroll a page down or up, or half a page |
| `g` `G` | Go to the top or the bottom |
| `z` | Open the folded lines chosen, or fold them again |
| Enter | Open folded lines, fold a file, or open the file at a line |
| `e` | Open the file at the chosen line |
| `s` | Stage the changes of the chosen line or run, or unstage them |
| Shift+`j` `k`, Shift+↓ ↑ | Choose more rows, as do Shift-click and a drag |
| `c` | Comment on the rows chosen, or edit the comment chosen |
| Delete | Delete the comment chosen |
| ⌘C | Copy the lines chosen with their path and line numbers |
| Escape | Choose one row again |

### Review comments

Review an agent's changes, then hand it the review in one paste. Choose lines in a diff and press `c`, or click the
**+** by the line under the pointer, or select lines in a file and press ⇧⌘M (**Add Review Comment**), and type a
comment: ⌘Enter keeps it, Escape drops it. In a diff the comment shows under its lines, with buttons to edit or delete
it, and a bar by the line numbers marks its lines. In a file the bar marks them too, and the comment shows after the
last of them: click it, or run the command on its lines, to edit it. The scroll bar marks where each comment is.
Comments work in the diff of a commit too. The status bar counts them, with a menu to go to each.

**Send Review Comments to Terminal**, from the button in the diff's toolbar, that menu, the **Git** menu or the
command palette, pastes every comment into the terminal used last, without pressing Enter, so you can add to it before
it goes to the agent, and clears them. **Copy Review Comments** copies them instead. Each says where its lines are, relative to the folder, then shows
them, as a diff when it was made in one, then the comment, numbered when there are more than one:

````
cmd/mayoi/diffview.go:1228-1229
```diff
-	if ev.Kind != ui.InputKeyDown || ev.Mods&^ui.Shift != 0 {
+	if ev.Kind != ui.InputKeyDown {
```
Not here, the check belongs in the section before.
````

A comment follows its lines as the file changes. When they are no longer in the file, it says it is outdated, and
keeps the lines as they were. Comments last until MyCode quits.

### Merge conflicts

A file Git says is in conflict shows each block of conflict markers tinted: the current side in green, the incoming
side in the accent color, and a common ancestor's section, as diff3 writes it, faint. On the `<<<<<<<` line of each,
**Accept Current**, **Accept Incoming** and **Accept Both** resolve it, as a step of undo. The **Git → Merge
Conflicts** menu and the command palette have them for the conflict at the caret, **Accept All Current Changes** and
**Accept All Incoming Changes** for the whole file, and **Next Conflict** and **Previous Conflict**; they take VS
Code's `merge-conflict.*` names in `keybindings.json`. Once the last conflict of a file is resolved, a toast offers to
**Stage** it, saving it first.

### Stash

**Git → Stash**, the **Stash** submenu of source control's **⋯** menu and the command palette put the changes in the
stash, with a message or none, and the files Git does not track too with **Stash (Include Untracked)…**; the toast's
**Pop** brings them back. **Stash Changes…** in the menu of a changed file stashes that file alone, or the files
chosen, untracked or not. **Apply Latest Stash** and **Pop Latest Stash** bring the last back, keeping it or not.
**Apply Stash…**, **Pop Stash…**, **View Stash…** and **Drop Stash…** open a box of the stash's entries, found by
message, each with a menu of all four: viewing shows an entry's changes in a tab, as a commit's, and dropping asks
first. Changes staged when stashed are staged again. When they clash with the work tree's, the files are left in
conflict to resolve, and the entry is kept.

### Branches and remotes

The branch in the status bar shows how far it is ahead of its upstream (↑) and behind it (↓). Click it to switch
branches, create one, or fetch, pull and push. Switching waits until open files are saved.

**Switch Branch…**, from the branch at the top of source control, the status bar's menu or the **Git** menu, opens a box
of the branches, local and of the remotes, the one checked out first and then the one committed to last. Each shows the
subject of its last commit and how long ago it was made. Type to find one by name, or type a new name to create a branch
from the one checked out. Choosing a remote's branch checks out a local branch that tracks it.

**Rename Branch…** renames the branch checked out, from the status bar's menu, the **Git** menu or the command palette;
a branch that tracked an upstream stops tracking it, so the next push publishes it under its new name. **Delete
Branch…** opens the same box to choose a branch to delete, leaving out the one checked out: a remote's branch is deleted
on its remote. Deleting asks first, offers to delete the branch's upstream with it, asks again when its commits are
merged nowhere, and the toast's **Undo** brings the branch back at its commit. A branch's menu in the box, and a
commit's menu in **COMMITS** for the branches at it, rename and delete them too.

Pull fast-forwards. When the branch and its upstream have diverged, it asks to **Pull (Rebase)** or **Pull (Merge)**
instead, which are also in the menus and the command palette, and put the work tree's changes aside while they run.
Push sets the upstream the first time. When the remote rejects a push, as after an amend or a rebase, MyCode offers to
pull or to **Force Push**, which uses `--force-with-lease`, so commits pushed there since the last fetch are not lost;
**Force Push…** is in the menus too. **Sync** pulls then pushes, and is the button of a clean work tree that is both
ahead of its upstream and behind it. Git never prompts for a password inside MyCode: it uses
your SSH agent and credential helper, and if those fail, the error says to run the command once in the terminal.

## Image viewer

PNG, JPEG, GIF, WebP and BMP files open in a viewer, fitted to the view on a checkerboard.

- ⌘= and ⌘- zoom, as does scrolling with ⌘ held. ⌘0 fits the image again.
- Double-click toggles between fitted and actual size.
- Drag or scroll to pan an image larger than the view.
- The image reloads when the file changes.

An SVG opens as text. ⇧⌘V, or the button at the end of the breadcrumbs, shows it as an image that updates as you type.

Markdown (`.md` and `.markdown`) opens as text too. ⇧⌘V or the same button shows a read-only, scrollable preview with headings, formatted text, links, nested lists, task lists, quotes, highlighted code, tables and local images. Split with ⌘\ to keep source in one column and a live preview in the other. Preview state is restored with the session. Remote images show their alt text without network requests. A path starting with `/` is taken from the root of the file's Git repository, or else of the workspace, as GitHub takes it. HTML comments and front matter are hidden, `<br>` breaks the line, and other HTML is displayed as text.

## Columns

The editor splits into columns side by side, each with its own tabs, and you resize them by dragging the handle between
two columns. A file can show in several columns at once. Those columns share its text and undo history, and each keeps
its own caret and scroll position. Drag a tab along its strip, into another column, or to the edge of a column to give it
a new column.

Choose **Lock Column** in a tab's menu to keep a column for terminals, or **Move to Locked Right Column** in a
terminal tab's or panel terminal's menu to move the running terminal there in one step. The lock in the tab strip unlocks
the column. Files, images and diffs opened from the Explorer, Search, Quick Open or Source Control go to the unlocked
column that has the keyboard, or the one used last when a locked column has it. Dragging a tab or file into a locked
column still puts it there. Closing files keeps at least one unlocked column beside the locked ones, without widening
them, and ⌘W closes an extra empty column. A locked column stays when its last terminal exits and offers **New
Terminal**. Locks, widths and the last file column come back with each project's session. The command palette has
**Toggle Column Lock** and **Move Terminal to Locked Right Column**, which take keyboard shortcuts.

Files dragged from the Finder open where you drop them: in a column after the tab shown, on its tab strip where the
marker shows, or on the edge of a column in a new column there. Dropped elsewhere, as on the explorer, they open in the
file workspace, avoiding locked columns. A dropped folder opens as `mycode <dir>` opens it.

Files dragged from the explorer, from source control's changes or from the search results open in the same places. A
search match opens with the match selected.

## Terminal

Ghostty's emulator (libghostty-vt), in the bottom panel or in a column tab. You can run several terminals, move one
between the panel and a column by dragging it or from its menu, and maximize the panel. Terminal colors follow the theme.
Files dropped on a terminal type their paths, quoted for the shell. ⌘V with only an image on the clipboard sends an empty
bracketed paste, as VS Code's terminal does, so that Claude Code pastes the screenshot. Selecting text copies it, as
in Ghostty and iTerm2: a drag, a double click for a word, a triple click for a line, Shift with a drag in a program
that takes the mouse, or Select All. `terminalCopyOnSelect` turns it off. Ctrl+click (⌘-click on macOS) opens a link
in the browser, and a file path, as `src/app.go:12:5`, in the editor at its line and column; a folder of the project
shows in the Explorer. While Ctrl (⌘ on macOS) is held, the link under the pointer is underlined, with a hand, as in
VS Code.

Terminal profiles choose the shell, as in VS Code. MyCode finds PowerShell 7, Windows PowerShell, Command Prompt, Git
Bash on Windows, and the shells of `/etc/shells` on macOS and Linux. The **⌄** button by the panel's **+**
starts a terminal of any of them and chooses the default, the shell **+** and New Terminal start; so do
**View → New Terminal with Profile** and **View → Default Terminal Profile**, and the command palette's
**New Terminal: …** and **Set Default Terminal: …**. Shells of your own go in `terminalProfiles` in the settings;
one whose program the machine does not have is left out. Each terminal's chip has a cross that closes it, and with
two or more, arrows by **+** go to the previous and next terminal (**Previous Terminal** and **Next Terminal**).

The gear at the bottom left, at the foot of the project rail or at the start of the status bar without it, is the
Manage menu, as in VS Code: the command palette, settings, keyboard shortcuts, theme and default terminal.

On Windows and Linux the shell has the keys with Ctrl, which edit its line, except the workbench's: Quick Open, the
Command Palette, the terminal and the sidebar toggles, Next and Previous Tab, Alt+1 to Alt+9 and zoom, and every
Ctrl+Shift shortcut but Ctrl+Shift+C and Ctrl+Shift+V, the terminal's copy and paste, and those of the function keys.

## Quick open

⌘P, or the search box in the title bar, opens a fuzzy file search with recent files first. In a Git work tree it lists
the files Git tracks, so build output stays out.

- Type `:42` to go to line 42.
- Type `@` to list the file's functions, types and headings.
- Type `>`, or press ⇧⌘P, to run any command by name. Each shows its menu, its shortcut and a check when it is on,
  and the commands run last come first.

## Find and replace

⌘F finds and ⌥⌘F replaces, with options for match case, whole word and regular expressions (`$1` refers to a group). In
large files, matches are found in the background as you type.

## Search

The button beside **EXPLORER** with a magnifying glass, ⇧⌘F or **Edit → Find in Files** searches every file of the
folder, as quick open lists them, with options for match case, whole word and regular expressions. The selection, when
it is on one line, becomes the query. Results come in as they are found, a line for each match under a header for its
file, with its line number; click a header to fold it, or **Collapse All** in the title. Click a match, or move to it, and
the editor shows it, selected, in the preview tab, while the keyboard stays in the results; Enter or a double click
keeps it open in a tab and moves the keyboard to it. ↓ goes from the query to the results, where ↓ and ↑ move from
match to match; ↑ on the first match, or Escape, goes back to the query. A thin bar under the title moves while a search runs.

- Files with unsaved edits are searched as they are in the editor, and the results follow a file as you type in it or
  it changes on disk.
- Binary files and files over 4 MB are passed by, and the search stops at 20,000 matches.
- **⋯** shows **files to include** and **files to exclude**: patterns separated by commas, such as `*.go, web/**`.
  `*` and `?` match within a name, `**` any folders, and `{ts,tsx}` either. A pattern without a slash, as `*.ts` or
  `testdata`, matches a name anywhere; one with a slash matches from the folder's top. A folder's pattern takes the
  files in it.

### Replace

The arrow beside the query (⇧⌘H, **Edit → Replace in Files**) shows the replacement. Each match then shows struck out,
with what replaces it beside it. With regular expressions, `$1` refers to a group.

- **Replace All**, beside the replacement, asks first, then replaces every match.
- The button on a file's header replaces its matches, and the one on a match replaces it alone.
- A file open in the editor changes as one step of its undo. A file not open is written at once, keeping its line
  endings and permissions, and that cannot be undone, which Replace All says before it starts.
- Matches are found again in the text as it is when you replace. A single match that moved since the search is left
  alone, with a message to search again.

## Windows

Each folder gets its own window.

- **Open Folder…** (⌘O) opens a folder in the current window.
- **Open Folder in New Window…** (⌥⌘O), or ⌘-clicking a recent folder (or pressing ⌘↵ on it), opens it in a new window.
- **File → Open Recent** lists the last ten folders, except the window's own and any no longer on disk, and has
  **Clear Recently Opened**. On macOS the Dock icon's menu lists them too.
- ⌃R (or **Open Recent → More…**) finds a recent folder by name: ↵ opens it in the current window, ⌘↵ in a new window.
  When a terminal has the keyboard, ⌃R goes to the shell instead.
- Opening a folder that another window already has brings that window to the front instead.

### Project tabs

**View → Project Tabs**, on by default, keeps every folder open in one window instead, so you don't switch windows to
change projects.

- A rail on the far left has a square for each project, with its folder's initials, the one shown marked with a pill
  along the rail's edge, and a dot on any with unsaved changes. Its tip gives the project's name, its folder and the
  keys that show it. The rail always shows, with a **+** button after the squares that adds a project.
- **View → Project Icons** shows each project's favicon or logo in its square instead of the initials, from its
  well-known icon files, `favicon.ico` included, a mygo app's icon (`mygo.json`'s `icon`, or `resources/icon.png`),
  the icon its sources declare (`site/index.html` and `docs/index.html` among them), or a macOS app's `.icns` or Xcode
  AppIcon. A project without one keeps its initials.
- Drag a square along the rail to reorder the projects, and drop a folder from the Finder on the rail to add it.
- Clicking a square shows that project, with its tabs, columns, terminals, Explorer and source control as it left
  them, each editor with its caret and scroll position. Each project keeps its own layout: what its sidebar shows,
  whether it is open and how wide, and the panel's height. A new project starts with the layout of the one shown. ⇧⌘] and ⇧⌘[ (**Go → Next Project** and **Previous
  Project**) step along the rail, and ⌃⌘1…9 (Ctrl+Alt+1…9 on Windows and Linux) show one by its place.
- Opening a folder, with ⌘O, ⌥⌘O, Open Recent, the welcome page or `mycode <dir>`, adds it to the rail, or shows
  it if it is there already. The `+` after the squares opens one too.
- A square's context menu reveals the folder in the Finder, copies its path, and closes the project or the others.
- **File → Close Project**, the square's context menu, or ⌘W with no tab left closes a project, asking about its
  unsaved changes first. Closing the window closes them all, and they open again at the next start, in the rail's
  order.
- Leaving a project saves its files that save themselves. Its terminals keep running out of sight, and one that rings
  its bell or sends a notification (OSC 9 or 777) marks the project's square in the accent until it shows again.
- Turning Project Tabs on gathers the open windows into the one in front, and turning it off parts the projects into a
  window each again.

## The `mycode` command

On macOS, **File → Install 'mycode' Command** installs the command into `~/.local/bin` when that directory is on your
`PATH`, and otherwise into `/usr/local/bin`, which asks for your password.

On Windows, the installed app sets it up as it starts, as VS Code's installer does, for the user alone, without
administrator rights:

- `mycode.cmd`, for PowerShell and Command Prompt, and `mycode`, for Git Bash, in `%LOCALAPPDATA%\MyCode\bin`,
  which goes on the user's `PATH`. Terminals opened before keep their `PATH`: open a new one.
- **Open with MyCode** in File Explorer's menu of a folder, of the inside of a folder, of a drive and of a file. On
  Windows 11 it is under **Show more options**.
- **File → Uninstall 'mycode' Command and Explorer Menu** takes them away, and they stay away;
  **File → Install 'mycode' Command and Explorer Menu** puts them back.

- `mycode .` opens the current folder, in a new window or the one that already has it, or with project tabs in a new
  tab.
- `mycode <file>` opens a file in the window whose folder contains it.

The command returns immediately, and starts MyCode if it isn't running.

## Appearance and persistence

**View → Theme** picks a theme, MyCode, The Matrix, Claude, or one of the well-known open-source ones: Catppuccin,
Dracula, Everforest, GitHub, Gruvbox, Nord, One, Rosé Pine, Solarized and Tokyo Night. Apart from it you choose whether
the window follows the system's light or dark mode or is always Light or Dark; each theme has a light and a dark kind
but The Matrix and Dracula, which are always dark, and greys out Light and Dark.
The Matrix is phosphor green on black, with the whole window in the code's font, file icons in greens, and red and amber
kept for what is removed, failed or changed. Digital rain falls behind the welcome page while the window has the
keyboard, and holds still without it or when the system asks for reduced motion. Claude is Anthropic's ivory and warm
near-black with Claude's orange, in a light and a dark kind. Clawd, Claude Code's character, takes the logo's place on
the welcome page and sits at the start of the status bar: it blinks now and then, and hops while a Git command or a search of the files
runs, and holds still as the rain does. **View → Sidebar on Right**
moves the sidebar to the right of the editors. It remembers the sidebar's side, the sidebar and panel sizes, and every
window with its folder, frame, columns and tabs, each tab with its caret, selection, scroll position and own word wrap,
and the folders open in the Explorer. Started without a folder, MyCode reopens the windows that were open when it quit.
A recent folder closed, by closing its window, **File → Close Folder** or opening another folder in its window, opens
again with its tabs, columns and Explorer as they were. Closing the last window quits the app.

## Settings

**File → Open Settings** (⌘,) opens `settings.json` in a tab. Saving it applies its preferences in every window at once:
the code's and the terminal's fonts, weight, ligatures and line height, the theme and appearance, auto save, word wrap,
the diff layout and more. MyCode keeps the windows, tabs, recent folders and layout itself, in `state.json` beside
it. See [SETTINGS.md](SETTINGS.md) for every key and where the files are.

## Keyboard shortcuts

**File → Open Keyboard Shortcuts** opens `keybindings.json`, in VS Code's format, so a VS Code or Cursor file can be
pasted in. Saving it applies it in every window at once. It binds keys and chords to MyCode's commands or VS Code's
names for them, with `when` conditions. See [SETTINGS.md](SETTINGS.md#keybindingsjson) for the format, and for the
shortcuts that differ on Windows and Linux.

Some commands are only in the command palette: **Copy Path of Active File**, **Copy Relative Path of Active File**,
**Reveal Active File in Finder** (File Explorer on Windows), **Indent Using Tabs** and **Indent Using 2, 4 or 8 Spaces**. **Selection → Sort Lines
Ascending**, **Sort Lines Descending** and **Transform to Camel Case** work on the lines selected, or every line, and on
the words selected, or the caret's.

## Updates

Release builds check GitHub Releases for a new version once a day, 10 seconds after launch when a check is due, and
**MyCode → Check for Updates…** (**Help → Check for Updates…** on Linux and Windows) checks right away. A window shows the
release notes and offers to install the update, skip that version or remind you later. Updates download only what
changed when they can, are checked against MyCode's signing key, and apply when MyCode relaunches. Development builds, and
copies MyCode can't write to, never check.
