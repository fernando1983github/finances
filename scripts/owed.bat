@echo off
SETLOCAL EnableDelayedExpansion

REM hledger -f ~\master.journal balance -E "assets:receivable"
REM hledger -f ~\master.journal balance -E "assets:receivable:(luis)"
REM hledger -f ~\master.journal balance -E "(luis|wife)"

REM If no arguments are passed, show all receivables
if "%~1"=="" (
    hledger -f "%USERPROFILE%\master.journal" balance -E "assets:receivable"
    exit /b
)

REM Build pipe-separated pattern from all arguments (e.g., luis|wife)
set "NAMES="
for %%A in (%*) do (
    if defined NAMES (
        set "NAMES=!NAMES!|%%~A"
    ) else (
        set "NAMES=%%~A"
    )
)
echo "!NAMES!"

hledger -f "%USERPROFILE%\master.journal" balance -E "assets:receivable:(!NAMES!)"

REM owed luis - single person
REM owed luis wife - multiple people
REM owed - lists everyone