cpu_usage() {
  local a b
  a=$(awk '/^cpu /{print $2+$3+$4+$5+$6+$7+$8+$9, $5+$6}' /proc/stat)
  sleep 1
  b=$(awk '/^cpu /{print $2+$3+$4+$5+$6+$7+$8+$9, $5+$6}' /proc/stat)
  echo "$a $b" | awk '{t=$3-$1; i=$4-$2; printf "%.1f", (t>0 ? (t-i)*100/t : 0)}'
}

# check_df FLAG LIMIT LABEL
check_df() {
  local pct mount
  while read -r pct mount; do
    pct=${pct%\%}
    [[ $pct =~ ^[0-9]+$ ]] || continue
    if over "$pct" "$2"; then warn "$3 ${pct}% on $mount"; else ok "$3 ${pct}% on $mount"; fi
  done < <(df "$1" 2>/dev/null | awk 'NR>1 && $1!~/^(tmpfs|devtmpfs|udev|none|shm|\/dev\/loop)/ {print $5, $6}')
}

run_health() {
  section "System"
  info "Host: $(uname -n) | Kernel: $(uname -r)"
  info "Uptime: $(awk '{printf "%dd %dh %dm", $1/86400, $1%86400/3600, $1%3600/60}' /proc/uptime)"

  section "CPU and Memory"
  local cpu mem load cores limit z
  cpu=$(cpu_usage)
  if over "$cpu" "$CPU_WARN"; then warn "CPU ${cpu}%"; else ok "CPU ${cpu}%"; fi
  mem=$(awk '/^MemTotal/{t=$2} /^MemAvailable/{a=$2} END{printf "%.1f", (t-a)*100/t}' /proc/meminfo)
  if over "$mem" "$MEM_WARN"; then warn "Memory ${mem}%"; else ok "Memory ${mem}%"; fi
  load=$(awk '{print $1}' /proc/loadavg)
  cores=$(nproc)
  limit=$(awk -v c="$cores" -v p="$LOAD_PER_CORE_WARN" 'BEGIN{print c*p}')
  if over "$load" "$limit"; then warn "Load $load ($cores cores)"; else ok "Load $load ($cores cores)"; fi

  section "Disk"
  check_df -P "$DISK_WARN" "Disk"
  check_df -Pi "$INODE_WARN" "Inodes"

  section "Processes"
  if have ps; then
    info "Top 5 by memory:"
    ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -n 6
    z=$(ps -eo stat= | grep -c '^Z')
    if (( z > 0 )); then warn "$z zombie process(es)"; else ok "No zombie processes"; fi
  else
    info "ps not available"
  fi
}
