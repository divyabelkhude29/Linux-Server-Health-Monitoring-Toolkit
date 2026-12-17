#!/usr/bin/env bash
ROOT=$(cd "$(dirname "$0")/.." && pwd)
export NO_COLOR=1
pass=0; bad=0
check() { if grep -q -- "$2" <<<"$out"; then echo "PASS $1"; pass=$((pass+1)); else echo "FAIL $1"; bad=$((bad+1)); fi; }
out=$(bash "$ROOT/bin/shmt" logs "$ROOT/samples/auth.log" "$ROOT/samples/syslog")
check "failed login count" "15 failed logins"
check "top IP" "12 203.0.113.45"
check "top user" "12 admin"
check "OOM detection" "Out-of-memory"
check "segfault detection" "Segfaults"
out=$(bash "$ROOT/bin/shmt" health)
check "health runs" "Summary:"
check "CPU value shown" "CPU [0-9]"
out=$(bash "$ROOT/bin/shmt" troubleshoot service 'bad;name')
check "input validation" "valid service name"
echo "$pass passed, $bad failed"
(( bad == 0 ))
