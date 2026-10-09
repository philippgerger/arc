#!/bin/zsh
# Creates the AI-only kb of one feature in the current repo/workspace.
# usage: init.sh <feature> [purpose]   (run from the repo root)
set -e
feature=$1; purpose=${2:-"(one-line purpose)"}
[ -z "$feature" ] && { echo "usage: init.sh <feature> [purpose]"; exit 1; }
here=${0:A:h}
kb=.context/kb/$feature
[ -e $kb ] && { echo "exists: $kb (not overwritten)"; exit 1; }
mkdir -p $kb .context/scratch .context/tools
branch=$(git branch --show-current 2>/dev/null || echo "?")
base=$(git rev-parse --abbrev-ref origin/HEAD 2>/dev/null || echo "origin/main")
head=$(git rev-parse --short HEAD 2>/dev/null || echo "?")
date=$(date +%F)
for f in $here/../templates/kb/*.md; do
  sed -e "s#{{DATE}}#$date#g" -e "s#{{FEATURE}}#$feature#g" -e "s#{{PURPOSE}}#$purpose#g" \
      -e "s#{{BRANCH}}#$branch#g" -e "s#{{BASE}}#$base#g" -e "s#{{HEAD}}#$head#g" \
      -e "s#{{CODE_ROOTS}}#(fill)#g" -e "s#{{DOCS}}#(fill)#g" $f > $kb/${f:t}
done
if [ ! -e .context/README.md ]; then
  printf '# .context (AI working memory of this workspace; gitignored)\nstart: `kb/%s/INDEX.md` · workflow: skill `stick-and-poke`\nnever read: `_archive/`\n' $feature > .context/README.md
fi
git check-ignore -q .context 2>/dev/null || echo "warning: .context is not gitignored here"
echo "created $kb"; ls $kb
