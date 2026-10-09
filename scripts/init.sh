#!/bin/sh
# Creates the AI-only kb of one feature at the root of the current git repo/workspace.
# usage: sh init.sh <feature> [purpose]   (run from anywhere inside the repo)
set -e
feature=$1; purpose=${2:-"(one-line purpose)"}
[ -z "$feature" ] && { echo "usage: init.sh <feature> [purpose]"; exit 1; }
case $feature in */*|.*) echo "feature must be a plain name (no '/', no leading '.')"; exit 1;; esac
here=$(cd "$(dirname "$0")" && pwd)
root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not inside a git repo"; exit 1; }
cd "$root"
kb=.context/kb/$feature
[ -e "$kb" ] && { echo "exists: $kb (not overwritten)"; exit 1; }

branch=$(git branch --show-current 2>/dev/null); [ -n "$branch" ] || branch="(detached)"
base=$(git rev-parse --abbrev-ref origin/HEAD 2>/dev/null) || base=""
if [ -z "$base" ]; then
  for b in origin/main origin/master main master; do
    git rev-parse -q --verify "$b" >/dev/null 2>&1 && { base=$b; break; }
  done
fi
[ -n "$base" ] || base="(unknown)"
head=$(git rev-parse --short HEAD 2>/dev/null || echo "(no commits)")
date=$(date +%Y-%m-%d)

# escape for a sed replacement with '#' as delimiter
esc() { printf '%s' "$1" | sed -e 's/[\\#&]/\\&/g'; }

mkdir -p "$kb" .context/scratch .context/tools
for f in "$here"/../templates/kb/*.md; do
  sed -e "s#{{DATE}}#$date#g" -e "s#{{FEATURE}}#$(esc "$feature")#g" -e "s#{{PURPOSE}}#$(esc "$purpose")#g" \
      -e "s#{{BRANCH}}#$(esc "$branch")#g" -e "s#{{BASE}}#$(esc "$base")#g" -e "s#{{HEAD}}#$head#g" \
      -e "s#{{CODE_ROOTS}}#(fill)#g" -e "s#{{DOCS}}#(fill)#g" "$f" > "$kb/$(basename "$f")"
done

if [ ! -e .context/README.md ]; then
  printf '# .context (AI working memory of this workspace; never commit)\nkbs: `kb/<feature>/INDEX.md` · workflow: skill `stick-and-poke`\nnever read: `_archive/`\n' > .context/README.md
fi

# keep .context out of git without touching committed files
if ! git check-ignore -q .context/README.md 2>/dev/null; then
  exclude=$(git rev-parse --git-path info/exclude)
  mkdir -p "$(dirname "$exclude")"
  printf '/.context/\n' >> "$exclude"
  echo "added /.context/ to $exclude (local only)"
fi
git ls-files --error-unmatch .context >/dev/null 2>&1 && echo "warning: files under .context are tracked by git"

echo "created $root/$kb"; ls "$kb"
