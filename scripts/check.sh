#!/bin/sh
# Read-only health check of the ARC kbs in this checkout. Reports problems; never writes, deletes or moves anything.
# usage: sh check.sh [feature]   (from anywhere inside the repo; no feature = all kbs)
# exit: 0 clean · 1 findings · 2 no kb / not a repo
root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not inside a git repo"; exit 2; }
cd "$root" || exit 2
[ -d .context/kb ] || { echo "no .context/kb in $root"; exit 2; }
if [ -n "$1" ] && [ ! -d ".context/kb/$1" ]; then echo "no kb: .context/kb/$1"; exit 2; fi

n=0
warn() { echo "  ! $*"; n=$((n + 1)); }
info() { echo "  i $*"; }   # fyi only: not a finding, nothing to fix on your own
days_of() { # YYYY-MM-DD → days since 1970-01-01 (civil calendar, POSIX arithmetic only)
  y=${1%%-*}; r=${1#*-}; m=${r%%-*}; d=${r#*-}; m=${m#0}; d=${d#0}
  [ "$m" -le 2 ] && y=$((y - 1))
  era=$((y / 400)); yoe=$((y - era * 400)); mp=$(((m + 9) % 12))
  doy=$(((153 * mp + 2) / 5 + d - 1)); doe=$((yoe * 365 + yoe / 4 - yoe / 100 + doy))
  echo $((era * 146097 + doe - 719468))
}
today=$(days_of "$(date +%Y-%m-%d)")
cur_branch=$(git branch --show-current 2>/dev/null)
budget_of() {
  b=$(head -n 1 "$1" | sed -n 's/.*budget: *\([0-9][0-9]*\).*/\1/p')
  if [ -n "$b" ]; then echo "$b"; return; fi
  case $(basename "$1") in INDEX.md) echo 20;; rules.md) echo 60;; map.md) echo 120;; howto.md) echo 60;; *) echo 40;; esac
}
# ids that start a line (`- X12 …`; `- X12: …` is a reference): wrong prefixes and duplicates
check_ids() { # file allowed-prefixes
  [ -f "$1" ] || return 0
  ids=$(sed -n 's/^- *\([A-Z][A-Z]*[0-9][0-9]*\) .*/\1/p' "$1")
  bad=$(printf '%s\n' "$ids" | grep -vE "^[$2][0-9]+$" | grep -v '^$' | tr '\n' ' ')
  [ -n "$bad" ] && warn "$(basename "$1"): ids outside $2: $bad"
  dup=$(printf '%s\n' "$ids" | grep -v '^$' | sort | uniq -d | tr '\n' ' ')
  [ -n "$dup" ] && warn "$(basename "$1"): duplicate ids: $dup"
  return 0
}

for kb in .context/kb/${1:-*}; do
  [ -d "$kb" ] || continue
  case $(basename "$kb") in _*) continue;; esac
  echo "kb $(basename "$kb")"
  for f in INDEX state rules map traps howto open; do [ -f "$kb/$f.md" ] || warn "$f.md missing"; done

  for p in "$kb"/*.md; do
    f=$(basename "$p")
    case $(head -n 1 "$p") in verified:*) ;; *) warn "$f: first line is not 'verified: …'";; esac
    v=$(head -n 1 "$p" | sed -n 's/^verified: *\([0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]\).*/\1/p')
    [ -n "$v" ] && [ $((today - $(days_of "$v"))) -gt 30 ] && info "$f: verified $v, over 30 days ago → check it against the code before you trust it"
    lines=$(wc -l < "$p" | tr -d ' '); budget=$(budget_of "$p")
    [ "$lines" -gt "$budget" ] && warn "$f: $lines lines, budget $budget → condense"
    long=$(awk 'length($0) > 200' "$p" | wc -l | tr -d ' ')
    [ "$long" -gt 0 ] && warn "$f: $long lines over 200 chars → split or shorten"
    case $f in INDEX.md|state.md|rules.md|map.md|traps.md|howto.md|open.md) ;;
      *) grep -q "$f" "$kb/INDEX.md" 2>/dev/null || warn "$f: extra file not listed in INDEX.md";; esac
    case $f in open.md) ;;
      *) s=$(grep -c '\.context/scratch/[^`[:space:]]' "$p"); [ "$s" -gt 0 ] && info "$f: $s lines point into scratch/ (keep those files)";; esac
    grep -inE '(password|passwd|secret|token|api[_-]?key)[a-z_]*[[:space:]]*[:=][[:space:]]*[^[:space:]<(`]{8,}' "$p" >/dev/null \
      && warn "$f: looks like a secret value → keep names only"
  done

  check_ids "$kb/rules.md" RD
  check_ids "$kb/open.md" BFQP

  # stale state: the branch line of state.md vs the checked-out branch (info: a kb may serve a worktree)
  if [ -f "$kb/state.md" ]; then
    b=$(sed -n 's/^- branch: *`\([^`]*\)`.*/\1/p' "$kb/state.md" | head -n 1)
    [ -n "$b" ] && [ -n "$cur_branch" ] && [ "$b" != "$cur_branch" ] && info "state.md: branch \`$b\` is not the current branch \`$cur_branch\` → check state.md"
  fi
  [ -f "$kb/map.md" ] && ! grep 'reuse:' "$kb/map.md" | grep -qv '(fill)' && info "map.md: no reuse: line (name 1-3 existing features whose patterns this feature copies)"

  # repo-root paths in map.md must exist (skip planned lines and paths relative to a code root)
  if [ -f "$kb/map.md" ]; then
    missing=$(grep -v '(planned)' "$kb/map.md" | grep -oE '`[^` ]+`' | tr -d '`' \
      | grep '/' | grep -vE '[<>*{}:]|\.\.\.|…' | grep -E '(/$|\.[A-Za-z0-9]+$)' | sed 's#^\./##' | sort -u \
      | while read -r path; do [ -e "${path%%/*}" ] && [ ! -e "$path" ] && echo "$path"; done)
    [ -n "$missing" ] && warn "map.md: paths not found: $(echo "$missing" | tr '\n' ' ')"
  fi
done

echo "workspace .context"
if [ -d .context/scratch ]; then
  size=$(du -sk .context/scratch | cut -f1)
  [ "$size" -gt 204800 ] && info "scratch/ is $((size / 1024)) MB (cleanup only if the owner asks)"
fi
loose=$(find .context -maxdepth 1 -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.webp' -o -name '*.log' -o -name '*.zip' -o -name '*.json' \) | wc -l | tr -d ' ')
[ "$loose" -gt 0 ] && info "$loose proof/data files at the top of .context/ (new ones → scratch/)"
if [ -d .context/tools ]; then
  t=$(grep -l 'scratch/' .context/tools/* 2>/dev/null | tr '\n' ' ')
  [ -n "$t" ] && info "tools that read from scratch/ (keep scratch): $t"
fi
git ls-files --error-unmatch .context >/dev/null 2>&1 && warn "files under .context are tracked by git"

if [ "$n" -eq 0 ]; then echo "ok"; exit 0; fi
echo "$n finding(s)"; exit 1
