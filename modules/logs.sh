# run_logs [auth_log] [sys_log]
run_logs() {
  local auth=${1:-$AUTH_LOG} sys=${2:-$SYS_LOG} count

  section "Authentication log: $auth"
  if [[ -r $auth ]]; then
    count=$(grep -c 'Failed password' "$auth")
    if (( count >= FAILED_LOGIN_WARN )); then warn "$count failed logins"; else ok "$count failed logins"; fi
    if (( count > 0 )); then
      info "Top source IPs (count, IP):"
      grep 'Failed password' "$auth" | sed -n 's/.* from \([0-9a-fA-F.:]*\) port .*/\1/p' \
        | sort | uniq -c | sort -rn | head -n 5
      info "Top targeted users (count, user):"
      grep 'Failed password' "$auth" | sed -E -n 's/.*Failed password for (invalid user )?([^ ]+) from.*/\2/p' \
        | sort | uniq -c | sort -rn | head -n 5
    fi
  else
    info "Not readable (try sudo)"
  fi

  section "System log: $sys"
  if [[ -r $sys ]]; then
    count=$(grep -ciE 'error|critical|fatal|panic' "$sys")
    if (( count > 0 )); then
      warn "$count error lines; last 5:"
      grep -iE 'error|critical|fatal|panic' "$sys" | tail -n 5
    else
      ok "No error lines"
    fi
    if grep -qiE 'out of memory|oom-killer' "$sys"; then fail "Out-of-memory events found"; fi
    if grep -qiE 'I/O error|EXT4-fs error' "$sys"; then fail "Disk or filesystem errors found"; fi
    if grep -qi 'segfault' "$sys"; then warn "Segfaults found"; fi
  elif have journalctl; then
    info "Using journalctl (errors, last 24h):"
    journalctl -p err --since "24 hours ago" --no-pager | tail -n 10
  else
    info "Not readable (try sudo)"
  fi
}
