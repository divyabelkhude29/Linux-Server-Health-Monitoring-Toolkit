tcp_open() { timeout 3 bash -c 'exec 3<>"/dev/tcp/$1/$2"' _ "$1" "$2" 2>/dev/null; }

run_network() {
  local h n t ip
  section "Interfaces and Routing"
  if have ip; then
    ip -brief addr
    if ip route | grep -q '^default'; then
      ok "Default route: $(ip route | awk '/^default/{print $3; exit}')"
    else
      fail "No default route"
    fi
  else
    info "'ip' not available (install iproute2)"
  fi

  section "Connectivity (ICMP)"
  if have ping; then
    for h in $PING_HOSTS; do
      if ping -c 2 -W 2 "$h" >/dev/null 2>&1; then ok "Ping $h"; else warn "Ping $h failed (ICMP may be blocked)"; fi
    done
  else
    info "ping not available"
  fi

  section "DNS"
  for n in $DNS_NAMES; do
    ip=$(getent hosts "$n" | awk '{print $1; exit}')
    if [[ -n $ip ]]; then ok "$n -> $ip"; else fail "Cannot resolve $n"; fi
  done

  section "TCP ports"
  for t in $TCP_CHECKS; do
    if tcp_open "${t%:*}" "${t##*:}"; then ok "$t open"; else fail "$t unreachable"; fi
  done

  section "Listening sockets"
  if have ss; then ss -tuln; else info "'ss' not available"; fi
}
