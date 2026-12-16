#!/usr/bin/env bash
set -euo pipefail

JOURNAL_FILE="$HOME/2026.journal"
ACCOUNTS=()
NOT_ACCOUNTS=()
TYPES=()
PERIOD=""
VALUATION_FLAG=""
EXCHANGE_CURR=""
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: hledger-bal.sh [options] [account_or_type ...]

You can pass accounts or types directly as arguments, or use options:

Options:
  -f, --file FILE         Journal file (default: ~/2026.journal)
  -a, --account LIST      Account pattern(s) to include (space/comma-separated; OR logic)
  -n, --not LIST          Account pattern(s) to exclude via not: (space/comma-separated)
  -t, --type TYPE(S)      Account type(s): A, L, E, R, X, C, V (or words: asset, liability,
                          equity, revenue, expense, cash, conversion)
  -p, --period PERIOD     Period filter (e.g. 2026-11, monthly, 2026-01..2026-06)
  -V, --value             Market / valuation mode (-V)
  -X, --exchange CURR     Convert to currency (-X CURR, e.g. -X '$')
      --dry-run           Print the hledger command without running it
  -h, --help              Show this help

Examples:
  # Match account named/containing "expenses"
  hledger-bal.sh expenses

  # Balance by account type X (expense)
  hledger-bal.sh -t X
  hledger-bal.sh -t expense

  # Match account named/containing "entertainment"
  hledger-bal.sh entertainment

  # Combine accounts, exclusions, and period naturally
  hledger-bal.sh entertainment -n "account1 account2" -p 2026-11

  # Multiple accounts (OR) from master journal with valuation
  hledger-bal.sh -f ~/master.journal "expenses:entertainment account2" -V
EOF
}

normalize_type() {
  local raw="${1,,}" # lowercase
  case "$raw" in
    a|asset|assets)             echo "A" ;;
    l|liability|liabilities)    echo "L" ;;
    e|equity)                   echo "E" ;;
    r|revenue|revenues|income)  echo "R" ;;
    x|expense|expenses)         echo "X" ;;
    c|cash)                     echo "C" ;;
    v|conversion|conversions)   echo "V" ;;
    *)
      # If user passed a single letter like A-Z, keep uppercase
      if [[ "${#1}" -eq 1 ]]; then
        echo "${1^^}"
      else
        echo "$1"
      fi
      ;;
  esac
}

add_tokens_to_list() {
  local mode="$1" # "acct" | "not" | "type"
  local raw="$2"
  local normalized="${raw//,/ }"
  local tok

  for tok in $normalized; do
    [[ -z "$tok" ]] && continue
    case "$mode" in
      acct)
        ACCOUNTS+=("$tok")
        ;;
      not)
        tok="${tok#not:}"
        NOT_ACCOUNTS+=("$tok")
        ;;
      type)
        TYPES+=("$(normalize_type "$tok")")
        ;;
    esac
  done
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      JOURNAL_FILE="${2:-}"
      shift 2
      ;;
    -a|--account)
      add_tokens_to_list "acct" "${2:-}"
      shift 2
      ;;
    -n|--not)
      add_tokens_to_list "not" "${2:-}"
      shift 2
      ;;
    -t|--type)
      add_tokens_to_list "type" "${2:-}"
      shift 2
      ;;
    -p|--period)
      PERIOD="${2:-}"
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
    --dry-run)
      DRY_RUN=1
      shift 1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      while [[ $# -gt 0 ]]; do
        add_tokens_to_list "acct" "$1"
        shift
      done
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      # Positional argument: treat as an account pattern by default
      add_tokens_to_list "acct" "$1"
      shift 1
      ;;
  esac
done

# Fix leading ~ if passed inside quotes (e.g., "~/2026.journal")
if [[ "$JOURNAL_FILE" == "~/"* ]]; then
  JOURNAL_FILE="$HOME/${JOURNAL_FILE#~/}"
fi

if [[ ! -f "$JOURNAL_FILE" ]]; then
  echo "Error: Journal file not found: $JOURNAL_FILE" >&2
  exit 1
fi

cmd=(hledger -f "$JOURNAL_FILE" balance)

for t in "${TYPES[@]}"; do
  cmd+=("type:${t}")
done

for acct in "${ACCOUNTS[@]}"; do
  cmd+=("$acct")
done

for excl in "${NOT_ACCOUNTS[@]}"; do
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

if [[ "$DRY_RUN" -eq 1 ]]; then
  printf '%q ' "${cmd[@]}"
  printf '\n'
  exit 0
fi

"${cmd[@]}" 