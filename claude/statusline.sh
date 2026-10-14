#!/usr/bin/env bash
set -uo pipefail

readonly MARGIN=4

rgb() { printf '\e[38;2;%d;%d;%dm' "0x${1:0:2}" "0x${1:2:2}" "0x${1:4:2}"; }

# Recessed doom-one and doom-one-light hues and greys, following the macOS appearance.
if [[ $(defaults read -g AppleInterfaceStyle 2>/dev/null) == Dark ]]; then
  orange=$(rgb c4876f) blue=$(rgb 6f9cc4) green=$(rgb 8aa36c) grey=$(rgb 7f858b)
else
  orange=$(rgb c07a5f) blue=$(rgb 5f82c4) green=$(rgb 5f8f5e) grey=$(rgb 8a8e93)
fi
reset=$'\e[0m'

input=$(cat)

IFS=$'\x1f' read -r model dir used size pct duration_ms effort cache_seen cache_expires cache_misses < <(jq -r '[
  (.model.display_name // "Claude"),
  (.workspace.current_dir // .cwd // "."),
  (.context_window.total_input_tokens // 0),
  (.context_window.context_window_size // 200000),
  ((.context_window.used_percentage // 0) | floor),
  ((.cost.total_duration_ms // 0) | floor),
  ((.effort | if type == "object" then .level else . end) // .effort_level // ""),
  (.prompt_cache.caching_observed // false),
  (.prompt_cache.expires_at // 0),
  (.prompt_cache.misses // 0)
] | map(tostring) | join("\u001f")' <<<"$input")

if [[ -z $effort ]]; then
  effort=${CLAUDE_CODE_EFFORT_LEVEL:-$(jq -r '.effortLevel // "default"' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json" 2>/dev/null)}
fi

cols=${COLUMNS:-}
if [[ -z $cols ]]; then
  cols=$( { stty size </dev/tty | cut -d' ' -f2; } 2>/dev/null)
fi
cols=$(( ${cols:-80} - MARGIN ))

common=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null || true)
if [[ -n $common ]]; then
  root=$(basename "$(dirname "$common")")
else
  root=$(basename "$dir")
fi

branch=$(git -C "$dir" branch --show-current 2>/dev/null || true)

human() {
  awk -v n="$1" 'BEGIN {
    if (n >= 1000000) printf "%.1fM", n / 1000000
    else if (n >= 1000) printf "%.0fk", n / 1000
    else printf "%d", n
  }'
}

elapsed=$((duration_ms / 1000))
if ((elapsed >= 3600)); then
  duration="$((elapsed / 3600))h$((elapsed % 3600 / 60))m"
elif ((elapsed >= 60)); then
  duration="$((elapsed / 60))m"
elif ((elapsed > 0)); then
  duration="${elapsed}s"
else
  duration=""
fi

tokens="$(human "$used")/$(human "$size")"

cache=""
if [[ $cache_seen == true ]] && ((cache_expires > 0)); then
  cache="$(date -r "$cache_expires" "+%d %b %H:%M" 2>/dev/null || date -d "@$cache_expires" "+%d %b %H:%M")"
fi
misses=""
((cache_misses == 1)) && misses="1 miss"
((cache_misses > 1)) && misses="$cache_misses misses"

plain="i  $model   i  $root   i     i  $effort   i  $tokens ($pct%)"
[[ -n $duration ]] && plain+="   i  $duration"
[[ -n $cache ]] && plain+="   i  $cache"
[[ -n $misses ]] && plain+="  $misses"
room=$((cols - ${#plain}))
if [[ -n $branch ]] && ((${#branch} > room)); then
  if ((room > 1)); then branch="${branch:0:room-1}…"; else branch=""; fi
fi

# Nerd Font glyphs; model, directory and branch match herdr-status-field-glyphs.
# Two spaces follow each one, since a patched glyph is drawn wider than its column.
# The context glyph is a pie filled in eighths, empty below one eighth.
slices=(󰄰 󰪞 󰪟 󰪠 󰪡 󰪢 󰪣 󰪤 󰪥)
slice=$(((pct > 100 ? 100 : pct) * 8 / 100))
field() { printf '%s%s  %s%s' "$1" "$2" "$3" "$reset"; }
sep="   "
line="$(field "$orange" 󰍛 "$model")${sep}$(field "$grey" 󱐋 "$effort")${sep}$(field "$blue"  "$root")"
[[ -n $branch ]] && line+="${sep}$(field "$green"  "$branch")"
[[ -n $duration ]] && line+="${sep}$(field "$grey" 󰔛 "$duration")"
[[ -n $cache ]] && line+="${sep}$(field "$grey" 󱘥 "$cache")"
[[ -n $misses ]] && line+="  ${orange}${misses}${reset}"
line+="${sep}$(field "$grey" "${slices[slice]}" "$tokens ($pct%)")"
printf '%s\n' "$line"
