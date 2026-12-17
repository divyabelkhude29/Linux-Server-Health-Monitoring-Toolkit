has_systemd() { have systemctl && [[ -d /run/systemd/system ]]; }
run_services() {
  local s
  section "Services"
  has_systemd || { info "systemd not running; skipping"; return 0; }
  for s in $SERVICES; do
    if systemctl is-active --quiet "$s"; then ok "$s is active"; else fail "$s is not active"; fi
  done
  info "Failed units:"
  systemctl --failed --no-legend --no-pager
}
