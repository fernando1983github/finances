#!/usr/bin/env bash
set -euo pipefail

JOURNAL_FILE="$HOME/2026.journal"
ACCOUNTS=()
NOT_ACCOUNTS=()
PERIOD=""
ACCT_TYPE=""
VALUATION_FLAG=""
EXCHANGE_CURR=""

usage() {
  cat <<'EOF'
Usage: hledger-bal.sh [options]

Options:
  -f, --file FILE         Journal file path (default: ~/2026.journal)
  -a, --account QUERY     Space/comma-separated account patterns to include (repeatable; matched with OR)
  -n, --not QUERY         Space/comma-separated account patterns to exclude via not: (repeatable)
  -p, --period PERIOD     Period filter passed to -p (e.g. 2026-11, monthly, 2026-01..2026-06)
  -t, --type TYPE         Account type code: A, L, E, R, X, C, V (adds type:TYPE)
  -V, --value             Pass -V (valuation / market value) to hledger balance
  -X, --exchange CURR     Pass -X CURR to hledger balance (e.g. -X '$')
  -h, --help              Show this help message

Examples:
  hledger-bal.sh -a "expenses:entertainment account2"
  hledger-bal.sh -a "expenses:entertainment" -n "account1 account2" -p 2026-11
  hledger-bal.sh -f ~/master.journal -t A -V
  hledger-bal.sh -f ~/master.journal -t X -X '$'
EOF
}

# ./balance.sh -a "entertainment, personal" -p 2026 -n "books, movies"
# ./balance.sh -t X -V -X $

parse_list() {
  local input="$1"
  local -n target_array="$2"
  # Replace commas with spaces and split on whitespace
  local normalized="${input//,/ }"
  for item in $normalized; do
    [[ -n "$item" ]] && target_array+=("$item")
  done
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      JOURNAL_FILE="${2:-}"
      shift 2
      ;;
    -a|--account)
      parse_list "${2:-}" ACCOUNTS
      shift 2
      ;;
    -n|--not)
      parse_list "${2:-}" NOT_ACCOUNTS
      shift 2
      ;;
    -p|--period)
      PERIOD="${2:-}"
      shift 2
      ;;
    -t|--type)
      ACCT_TYPE="${2:-}"
      shift 2
      ;;
    -V|--value)
      VALUATION_FLAG="-V"
      shift 1
      ;;
    -X|--exchange)
      EXCHANGE_CURR="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

# Expand leading ~ if passed as a literal string
if [[ "$JOURNAL_FILE" == "~/"* ]]; then
  JOURNAL_FILE="$HOME/${JOURNAL_FILE#~/}"
fi

if [[ ! -f "$JOURNAL_FILE" ]]; then
  echo "Error: Journal file not found: $JOURNAL_FILE" >&2
  exit 1
fi

cmd=(hledger -f "$JOURNAL_FILE" balance)

if [[ -n "$ACCT_TYPE" ]]; then
  cmd+=("type:${ACCT_TYPE}")
fi

for acct in "${ACCOUNTS[@]}"; do
  cmd+=("$acct")
done

for excl in "${NOT_ACCOUNTS[@]}"; do
  # Avoid double-prefixing if the user already wrote not:account1
  excl="${excl#not:}"
  cmd+=("not:${excl}")
done

if [[ -n "$PERIOD" ]]; then
  cmd+=(-p "$PERIOD")
fi

if [[ -n "$VALUATION_FLAG" ]]; then
  cmd+=("$VALUATION_FLAG")
fi

if [[ -n "$EXCHANGE_CURR" ]]; then
  cmd+=(-X "$EXCHANGE_CURR")
fi
echo "${cmd[@]}"
"${cmd[@]}"