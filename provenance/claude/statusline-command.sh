#!/usr/bin/env bash
# Claude Code status line: model name, context bar, token counts

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "unknown"')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
in_tok=$(echo "$input" | jq -r '.context_window.current_usage.input_tokens // empty')
out_tok=$(echo "$input" | jq -r '.context_window.current_usage.output_tokens // empty')

# Build context progress bar (20 chars wide)
if [ -n "$used_pct" ]; then
  filled=$(printf "%.0f" "$(echo "$used_pct * 20 / 100" | bc -l)")
  empty=$((20 - filled))
  bar=""
  for i in $(seq 1 "$filled"); do bar="${bar}#"; done
  for i in $(seq 1 "$empty");  do bar="${bar}-"; done
  ctx_str="[${bar}] $(printf '%.0f' "$used_pct")%"
else
  ctx_str="[--------------------] --%"
fi

# Token counts
tok_str=""
if [ -n "$in_tok" ] && [ -n "$out_tok" ]; then
  tok_str=" in:${in_tok} out:${out_tok}"
fi

printf '\033[0;36m%s\033[0m \033[0;33m%s\033[0m\033[0;37m%s\033[0m' \
  "$model" "$ctx_str" "$tok_str"
