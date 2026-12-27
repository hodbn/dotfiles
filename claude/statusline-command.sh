#!/bin/sh
# Claude Code statusLine command
# Mirrors ~/.dotfiles/zsh/prompt.zsh style:
#   <dirname>:<branch (green=clean, red=dirty)> [with unpushed] ›

input=$(cat)
cwd=$(echo "$input" | jq -r '.cwd')
ctx_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# Directory name (last component)
dir=$(basename "$cwd")

# Git branch and dirty state (run in cwd)
branch=$(git -C "$cwd" symbolic-ref HEAD 2>/dev/null | awk -F/ '{print $NF}')

if [ -n "$branch" ]; then
  if [ -z "$(git -C "$cwd" status --porcelain --untracked-files=no 2>/dev/null)" ]; then
    # Clean — green
    git_part=$(printf ':\033[1;32m%s\033[0m' "$branch")
  else
    # Dirty — red
    git_part=$(printf ':\033[1;31m%s\033[0m' "$branch")
  fi

  # Unpushed commits
  if git -C "$cwd" cherry -v @{upstream} 2>/dev/null | grep -q '^+'; then
    push_part=$(printf ' with \033[1;35munpushed\033[0m')
  else
    push_part=' '
  fi
else
  git_part=''
  push_part=' '
fi

# Context window usage with color: green <50%, yellow 50-79%, red ≥80%
ctx_part=''
if [ -n "$ctx_pct" ]; then
  pct_int=$(printf '%.0f' "$ctx_pct")
  if [ "$pct_int" -ge 80 ]; then
    ctx_part=$(printf '\033[1;31m%s%%\033[0m ' "$pct_int")
  elif [ "$pct_int" -ge 50 ]; then
    ctx_part=$(printf '\033[1;33m%s%%\033[0m ' "$pct_int")
  else
    ctx_part=$(printf '\033[0;32m%s%%\033[0m ' "$pct_int")
  fi
fi

printf '%s\033[0;36m%s\033[0m%s%s' "$ctx_part" "$dir" "$git_part" "$push_part"
