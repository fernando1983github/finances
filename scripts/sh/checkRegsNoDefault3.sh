#!/usr/bin/env bash

PERIOD=""
REGISTERS=""
EXCLUDES=""

# If no arguments are passed, run in interactive mode
if [[ $# -eq 0 ]]; then
    echo "Enter date range (e.g., 2026-11, 2026/10/01 to 2026/11/01, or thismonth):"
    read -rp "Period: " PERIOD
    read -rp "Registers to include (space-separated, leave blank for all): " REGISTERS
    read -rp "Registers to exclude (space-separated, leave blank for none): " EXCLUDES
else
    # Command-line mode using flags: -p (period), -r (registers), -x (exclude)
    while getopts "p:r:x:" opt; do
        case "$opt" in
            p) PERIOD="$OPTARG" ;;
            r) REGISTERS="$OPTARG" ;;
            x) EXCLUDES="$OPTARG" ;;
            *)
                echo "Usage: $0 [-p period] [-r \"reg1 reg2\"] [-x \"excl1 excl2\"]"
                exit 1
                ;;
        esac
    done
fi

# Validate period
if [[ -z "$PERIOD" ]]; then
    echo "Error: Period cannot be blank."
    exit 1
fi

# Build the query array (normalizing any commas to spaces)
QUERY_ARGS=()

for reg in ${REGISTERS//,/ }; do
    QUERY_ARGS+=("$reg")
done

for excl in ${EXCLUDES//,/ }; do
    QUERY_ARGS+=("not:$excl")
done

echo
echo "Running: hledger -f ~/master.journal reg ${QUERY_ARGS[*]} --drop=1 -p $PERIOD -X $"
echo

hledger -f "$HOME/master.journal" reg "${QUERY_ARGS[@]}" --drop=1 -p "$PERIOD" -X '$'

# read -n 1 -s -r -p "Press any key to continue..."
echo
