#!/bin/bash
echo 2026
echo how much do I owe on my credit cards
hledger -f ~/master.journal balance liabilities
