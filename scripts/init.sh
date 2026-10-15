#!/bin/sh
# Creates the AI-only kb of one feature at the root of the current git repo/workspace.
# usage: sh init.sh <feature> [purpose]          new kb from the templates
#        sh init.sh <feature> --from <kb dir>    copy a kb from another checkout/workspace
# Run from anywhere inside the repo. Never overwrites an existing kb.
set -e
feature=$1; [ $# -gt 0 ] && shift
from=""; purpose="(one-line purpose)"
if [ "$1" = "--from" ]; then from=$2; [ -n "$from" ] || { echo "--from needs a path"; exit 1; }
elif [ -n "$1" ]; then purpose=$1; fi
[ -z "$feature" ] && { echo "usage: init.sh <feature> [purpose | --from <kb dir>]"; exit 1; }
case $feature in */*|.*|-*|_*) echo "feature must be a plain name (no '/', no leading '.', '-' or '_')"; exit 1;; esac
if [ -n "$from" ]; then
  [ -f "$from/INDEX.md" ] || { echo "not a kb (no INDEX.md): $from"; exit 1; }
  from=$(cd "$from" && pwd)
fi
here=$(cd "$(dirname "$0")" && pwd)
root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not inside a git repo"; exit 1; }
cd "$root"
kb=.context/kb/$feature
[ -e "$kb" ] && { echo "exists: $kb (not overwritten)"; exit 1; }

mkdir -p .context/kb .context/scratch .context/tools
if [ -n "$from" ]; then
  cp -R "$from" "$kb"
  echo "copied $from → $kb (check state.md: branch, dev setup, ports belong to the old checkout)"
else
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

  mkdir -p "$kb"
  for f in "$here"/../templates/kb/*.md; do
    sed -e "s#{{DATE}}#$date#g" -e "s#{{FEATURE}}#$(esc "$feature")#g" -e "s#{{PURPOSE}}#$(esc "$purpose")#g" \
        -e "s#{{BRANCH}}#$(esc "$branch")#g" -e "s#{{BASE}}#$(esc "$base")#g" -e "s#{{HEAD}}#$head#g" \
        -e "s#{{CODE_ROOTS}}#(fill)#g" -e "s#{{DOCS}}#(fill)#g" "$f" > "$kb/$(basename "$f")"
  done
fi

if [ ! -e .context/README.md ]; then
  printf '# .context (AI working memory of this checkout; never commit)\nkbs: `kb/<feature>/INDEX.md` (skill `arc`) · reusable scripts: `tools/` · throw-away: `scratch/`\nnever read: `_archive/`, `scratch/`\n' > .context/README.md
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
