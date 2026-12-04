@echo off
SETLOCAL EnableDelayedExpansion

REM hledger -f ~\master.journal balance -E "assets:receivable"
REM hledger -f ~\master.journal balance -E "assets:receivable:(luis)"
REM hledger -f ~\master.journal balance -E "(luis|wife)"

set "NAMES="
set "OPTS="
set "NEXT_IS_VAL=0"

for %%A in (%*) do (
    set "ARG=%%~A"
    if "!NEXT_IS_VAL!"=="1" (
        set "OPTS=!OPTS! "%%~A""
        set "NEXT_IS_VAL=0"
    ) else if "!ARG!"=="-p" (
        set "OPTS=!OPTS! -p"
        set "NEXT_IS_VAL=1"
    ) else if "!ARG!"=="-b" (
        set "OPTS=!OPTS! -b"
        set "NEXT_IS_VAL=1"
    ) else if "!ARG!"=="-e" (
        set "OPTS=!OPTS! -e"
        set "NEXT_IS_VAL=1"
    ) else if "!ARG:~0,1!"=="-" (
        set "OPTS=!OPTS! %%A"
    ) else (
        if defined NAMES (
            set "NAMES=!NAMES!|%%~A"
        ) else (
            set "NAMES=%%~A"
        )
    )
)

if defined NAMES (
    hledger -f "%USERPROFILE%\master.journal" balance -E !OPTS! "assets:receivable:(!NAMES!)"
) else (
    hledger -f "%USERPROFILE%\master.journal" balance -E !OPTS! "assets:receivable"
)


REM owed2_periods luis - single person
REM owed2_periods luis wife - multiple people
REM owed2_periods - lists everyone


REM - Specific month (owed2_periods.bat luis -p "2026-11"): Shows Luis's activity and balance change for November 2026.
REM - Relative period (owed2_periods.bat luis wife -p "this month" or -p "last month"): Filters to the current or previous month.
REM - Custom date range (owed2_periods.bat luis -p "2026-10-01 to 2026-11-15"): Checks activity within exact start and end dates.
REM - Historical cutoff (owed2_periods.bat -e 2026-11-01): Shows everyone's running balance up to November 1, 2026 (note: -e is exclusive in hledger).
REM - Monthly breakdown columns (owed2_periods.bat luis wife -M -p "2026"): Adds -M (--monthly) to display each month in 2026 side-by-side.
REM - owed2_periods.bat luis -b 2026-11-01 -e 2026-12-01

REM SHOW ALL RECEIVABLES
REM hledger -f "%USERPROFILE%\master.journal" register "assets:receivable"
REM Specific people
REM hledger -f "%USERPROFILE%\master.journal" register "assets:receivable:(luis|wife)"
REM Specific people with a date cutoff, or period
REM hledger -f "%USERPROFILE%\master.journal" register "assets:receivable:luis" -e 2026-12-05
REM hledger -f "%USERPROFILE%\master.journal" register "assets:receivable:wife" -p 2026