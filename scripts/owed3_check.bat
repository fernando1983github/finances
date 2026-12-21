@echo off
SETLOCAL EnableDelayedExpansion

set "NAMES="
set "OPTS="
set "CMD=balance -E"
set "NEXT_IS_VAL=0"

for %%A in (%*) do (
    set "ARG=%%~A"
    if "!NEXT_IS_VAL!"=="1" (
        set "OPTS=!OPTS! "%%~A""
        set "NEXT_IS_VAL=0"
    ) else if /I "!ARG!"=="reg" (
        set "CMD=register"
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
    hledger -f "%USERPROFILE%\master.journal" !CMD! !OPTS! "assets:receivable:(!NAMES!)" "liabilities:reimbursement:(!NAMES!)"
) else (
    hledger -f "%USERPROFILE%\master.journal" !CMD! !OPTS! "assets:receivable" "liabilities:reimbursement"
)

REM see the chronological list of every loan and repayment—along with the running balance after each transaction
REM owed3_check.bat luis reg
REM owed3_check.bat wife reg

REM check balance
REM owed3_check.bat luis
REM owed3_check.bat wife

REM more params
REM owed3_check.bat reg wife luis
REM owed3_check.bat reg wife luis -p 2026-11
REM owed3_check.bat luis
REM owed3_check.bat bal luis wife -p 2026-12