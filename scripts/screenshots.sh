#!/usr/bin/env bash
# Takes the screenshots of the README and the docs site (docs/screenshots)
# headless: a copy of this repository is opened by the built app with
# --myzig-snapshot and a script, no window shown. Run it after `zig build`:
#
#   scripts/screenshots.sh [name...]     # all of them, or those named
#
# Each picture is 1280x820 points at 2x, saved at 1600x1000 (Python's
# Pillow scales it; without it the full size is kept).
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
app=${MYCODE_APP:-$root/zig-out/bin/mycode}
[ -x "$app" ] || app=$root/zig-out/bin/mycode.exe
out=$root/docs/screenshots
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# The copy: the last commit on a `main` of its own, with changes to show.
git clone -q "$root" "$work/mycode"
repo=$work/mycode
git -C "$repo" checkout -q -B main
g() { git -C "$repo" -c user.name=MyCode -c user.email=mycode@example.com -c commit.gpgsign=false "$@"; }
sed -i 's|^/// Runs `work(job)` on a thread, then `done(job)` on the main thread. The$|/// Runs `work(job)` on a thread of its own, then `done(job)` on the main thread. The|' "$repo/src/jobs.zig"
sed -i 's|^pub fn wake() void {$|pub fn wake() void {\n    if (is_ending) return;|' "$repo/src/jobs.zig"
sed -i '0,/A small, fast code editor written in Zig./s//A small, fast and friendly code editor written in Zig./' "$repo/README.md"
g add README.md
printf '# Roadmap\n\n- Review comments between the lines\n' > "$repo/docs/ROADMAP.md"
mkdir -p "$work/notes"
cp "$root/docs/FEATURES.md" "$work/notes/FEATURES.md"

# shot NAME SETTINGS SCRIPT [FOLDER...]
shot() {
	local name=$1 settings=$2 script=$3
	shift 3
	[ $# -gt 0 ] || set -- "$repo"
	if [ ${#only[@]} -gt 0 ] && [[ " ${only[*]} " != *" $name "* ]]; then return; fi
	local data=$work/data-$name
	rm -rf "$data" && mkdir -p "$data"
	printf '%s' "$settings" >"$data/settings.json"
	echo "$name"
	# A prompt that reads well in the terminal's picture.
	PS1='mycode $ ' MYCODE_DATA_DIR=$data "$app" "$@" --myzig-dark \
		--myzig-snapshot="$work/$name.png" --myzig-script="$script" >/dev/null
	if python3 -c 'import PIL' 2>/dev/null; then
		python3 -c 'import sys; from PIL import Image; Image.open(sys.argv[1]).resize((1600, 1000), Image.LANCZOS).save(sys.argv[2], optimize=True)' "$work/$name.png" "$out/$name.png"
	else
		cp "$work/$name.png" "$out/$name.png"
	fi
}

only=("$@")
P='shortcut:ctrl+shift+p;type:'
O='shortcut:ctrl+p;type:'
small='{"fontSize": 12, "terminalFontSize": 12}'

shot columns "$small" "frames:3;${O}src/jobs.zig;key:enter;frames:3;shortcut:ctrl+\\;frames:2;${O}src/doc.zig;key:enter;live:1;frames:3"
shot command-palette "$small" "frames:3;${O}src/main.zig;key:enter;live:1;${P}git;frames:3"
shot search "$small" "frames:3;${O}src/fswatch.zig;key:enter;frames:3;shortcut:ctrl+shift+f;type:jobs.post;live:2;frames:2"
shot markdown-preview "$small" "frames:3;${O}docs/FEATURES.md;key:enter;frames:3;shortcut:ctrl+\\;frames:2;click:Preview;frames:4"
shot scm-diff-split '{"fontSize": 12, "diffLayout": "split"}' "frames:3;shortcut:ctrl+shift+g;live:2;click:jobs.zig;live:2;frames:3"
shot commits "$small" "frames:3;shortcut:ctrl+shift+g;live:2;click:$(git -C "$root" log -1 --format=%s | cut -c1-24);live:2;frames:3"
shot terminal-tab "$small" "frames:3;${O}src/panel.zig;key:enter;frames:3;${P}New Terminal in Editor Area;key:enter;live:2;type:git log --oneline --no-decorate -12;key:enter;live:2;frames:2"
shot project-tabs '{"fontSize": 12, "projectTabs": true}' "frames:3;${O}src/shell.zig;key:enter;live:1;frames:3" "$work/notes" "$repo"
shot theme-matrix '{"fontSize": 12, "theme": "matrix"}' "frames:3;${O}src/themes.zig;key:enter;frames:3;${P}New Terminal;key:enter;live:2;type:git log --oneline --no-decorate -8;key:enter;live:2;frames:2"
shot change-peek "$small" "frames:3;${O}src/jobs.zig;key:enter;live:2;${P}Next Change;key:enter;frames:2;${P}Show Change;key:enter;frames:3"
