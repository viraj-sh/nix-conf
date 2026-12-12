
#!/usr/bin/env bash
MAXDEPTH=4
MAXFILES=3

walk() {
  local dir="$1" depth="$2" prefix="$3"
  (( depth > MAXDEPTH )) && return
  local -a entries=()
  local f
  while IFS= read -r -d '' f; do entries+=("$f"); done \
    < <(find "$dir" -mindepth 1 -maxdepth 1 -name '[!.]*' -print0 | sort -z)
  local files=0
  for f in "${entries[@]}"; do
    if [[ -d "$f" ]]; then
      echo "${prefix}$(basename "$f")/"
      walk "$f" $((depth+1)) "${prefix}    "
    else
      (( files >= MAXFILES )) && continue
      echo "${prefix}$(basename "$f")"
      ((files++))
    fi
  done
}

echo "$(basename "$PWD")/"
walk . 1 "    "
