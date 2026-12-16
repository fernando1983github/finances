#!/usr/bin/env bash

# If no arguments are passed at all, run in interactive mode
if [[ -z "$1" && -z "$2" ]]; then
    read -rp "Enter account (leave blank for all accounts): " ACCOUNT
    echo "Enter date range (e.g., 2026/10/01 to 2026/11/01, 2026-10, or thismonth):"
    read -rp "Period: " PERIOD
else
    # Command-line mode (arguments provided)
    ACCOUNT="$1"
    PERIOD="$2"
fi

# Validate period
if [[ -z "$PERIOD" ]]; then
    echo "Error: Period cannot be blank."
    exit 1
fi

echo

# Run with or without the account parameter based on whether ACCOUNT is empty
if [[ -z "$ACCOUNT" ]]; then
    echo "Running hledger for ALL accounts and period [$PERIOD]..."
    echo
    hledger -f "$HOME/master.journal" reg --drop=1 -p "$PERIOD" -X '$'
else
    echo "Running hledger for account [$ACCOUNT] and period [$PERIOD]..."
    echo
    hledger -f "$HOME/master.journal" reg "$ACCOUNT" --drop=1 -p "$PERIOD" -X '$'
fi

read -n 1 -s -r -p "Press any key to continue..."
echo
