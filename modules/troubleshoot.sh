# Read-only diagnosis: prints findings and next steps
troubleshoot_service() {
  local s=${1:-}
  [[ $s =~ ^[A-Za-z0-9@_.][A-Za-z0-9@_.-]*$ ]] || { fail "Give a valid service name"; return 0; }
  section "Service: $s"
  has_systemd || { info "systemd not running on this host"; return 0; }
  systemctl status "$s" --no-pager
  journalctl -u "$s" -n 20 --no-pager
  info "Next: fix the logged error, then 'sudo systemctl restart $s'."
}
run_troubleshoot() {
  case ${1:-} in
    cpu)
      section "High CPU / load"
      ps -eo pid,user,%cpu,etime,comm --sort=-%cpu | head -n 8
      info "Next: 'top -H -p PID' for threads; 'renice 10 -p PID' to lower priority." ;;
    memory)
      section "Memory pressure"
      grep -E '^(MemTotal|MemAvailable|SwapTotal|SwapFree)' /proc/meminfo
      ps -eo pid,user,rss,comm --sort=-rss | head -n 8
      info "Next: check 'dmesg -T | grep -i oom'; fix leaking services; review swap." ;;
    disk)
      section "Disk full"
      df -h /
      info "Largest directories under /var:"
      du -xh --max-depth=2 /var 2>/dev/null | sort -rh | head -n 8
      info "Next: rotate logs; 'journalctl --vacuum-size=200M'; 'lsof +L1' for deleted-but-open files." ;;
    network)
      run_network
      section "Order of diagnosis"
      info "Interface -> IP address -> default route -> ping IP -> DNS -> TCP port -> firewall." ;;
    service) troubleshoot_service "${2:-}" ;;
    *) echo "Usage: shmt troubleshoot {cpu|memory|disk|network|service NAME}"; return 2 ;;
  esac
}
