if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  R=$'\e[31m' G=$'\e[32m' Y=$'\e[33m' B=$'\e[1m' N=$'\e[0m'
else
  R='' G='' Y='' B='' N=''
fi
WARNINGS=0
FAILURES=0
section() { printf '\n%s== %s ==%s\n' "$B" "$1" "$N"; }
ok()   { printf '%s[ OK ]%s %s\n' "$G" "$N" "$*"; }
warn() { printf '%s[WARN]%s %s\n' "$Y" "$N" "$*"; WARNINGS=$((WARNINGS+1)); }
fail() { printf '%s[FAIL]%s %s\n' "$R" "$N" "$*"; FAILURES=$((FAILURES+1)); }
info() { printf '[INFO] %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }
# over VALUE LIMIT: true if VALUE >= LIMIT
over() { awk -v a="$1" -v b="$2" 'BEGIN{exit !(a+0>=b+0)}'; }
