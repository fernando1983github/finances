@echo off
REM @echo off
REM chcp 65001 >nul
REM set JOURNAL=%USERPROFILE%\master.journal
REM 
REM echo === Balance Sheet Equity (2026, in $) ===
REM hledger -f "%JOURNAL%" bse -p 2026 -sS -V -X $
REM 
REM echo.
REM echo === Monthly Balances (2026, valued at latest $ rate) ===
REM hledger -f "%JOURNAL%" bal -MTsS --drop=1 -p 2026 --value=then,$
REM 
REM echo.
REM echo === Income Statement (2026, cost basis) ===
REM hledger -f "%JOURNAL%" is -BMTsS --drop=1 -p 2026



REM @echo off
REM chcp 65001 >nul
REM setlocal
REM 
REM :: Use an explicit path or %USERPROFILE% instead of ~ in Windows .bat files
REM set "JOURNAL=%USERPROFILE%\master.journal"
REM 
REM echo ============================================================================
REM echo 1. BALANCE SHEET & EQUITY (2026) - NATIVE CURRENCY (EUR / $)
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bse -p 2026 -sS -V
REM 
REM echo.
REM echo ============================================================================
REM echo 2. BALANCE SHEET & EQUITY (2026) - CONVERTED TO $ AT LATEST MARKET RATE
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bse -p 2026 -sS --value=now,$
REM 
REM echo.
REM echo ============================================================================
REM echo 3. MONTHLY BALANCES (2026) - HISTORICAL RUNNING BALANCE IN $ (MARKET)
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bal -HMTsS --drop=1 -p 2026 --value=now,$
REM 
REM echo.
REM echo ============================================================================
REM echo 4. MONTHLY BALANCES (2026) - COST BASIS (PRINCIPAL / BOOK VALUE)
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bal -BMTsS --drop=1 -p 2026
REM 
REM echo.
REM echo ============================================================================
REM echo 5. SPECIFIC DATE RANGE (2026/09/01 TO 2026/09/03) - DAILY IN $
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bal -VDTsS --drop=1 -p "2026/9/1 to 2026/9/3" -X $
REM 
REM echo.
REM echo ============================================================================
REM echo 6. ASSET ACCOUNTS (2026) - COST BASIS
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bal -BMTsS --drop=1 -p 2026 type:A
REM 
REM echo.
REM echo ============================================================================
REM echo 7. INCOME STATEMENT (2026) - COST BASIS
REM echo ============================================================================
REM hledger -f "%JOURNAL%" is -BMTsS --drop=1 -p 2026
REM 
REM endlocal
REM pause




@echo off
@chcp 65001 >nul
@setlocal

@set "JOURNAL=%USERPROFILE%\master.journal"

REM echo ============================================================================
REM echo 1. BALANCE SHEET ^& EQUITY (2026) - CONVERTED TO $ AT PERIOD-END RATE
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bse -p 2026 -sS -V -X $
REM 
REM REM hledger -f "%JOURNAL%" bse -p 2026 -sS -B
REM REM hledger -f "%JOURNAL%" bse -p 2026 -sS -B -X $
REM 
REM echo.
REM echo ============================================================================
REM echo 2. BALANCE SHEET ^& EQUITY (2026) - CONVERTED TO $ AT LATEST MARKET RATE
REM echo ============================================================================
REM hledger -f "%JOURNAL%" bse -p 2026 -sS --value=now,$


hledger -f "%JOURNAL%" bse -p 2026 -sS -B
echo ============================================================================
echo 1. BALANCE SHEET ^& EQUITY (2026) - COST BASIS (INITIAL VALUE) IN $
echo ============================================================================
hledger -f "%JOURNAL%" bse -p 2026 -sS -B -X $

echo.
echo ============================================================================
echo 2. BALANCE SHEET ^& EQUITY (2026) - CONVERTED TO $ AT LATEST MARKET RATE
echo ============================================================================
hledger -f "%JOURNAL%" bse -p 2026 -sS --value=now,$

echo.
echo ============================================================================
echo 3. MONTHLY BALANCES (2026) - HISTORICAL RUNNING BALANCE IN $ (LATEST RATE)
echo ============================================================================
hledger -f "%JOURNAL%" bal -HMTsS --drop=1 -p 2026 --value=now,$

echo.
echo ============================================================================
echo 4. MONTHLY BALANCES (2026) - COST BASIS CONVERTED TO $
echo ============================================================================
hledger -f "%JOURNAL%" bal -BMTsS --drop=1 -p 2026 -X $

echo.
echo ============================================================================
echo 5. SPECIFIC DATE RANGE (2026/09/01 TO 2026/09/03) - DAILY IN $
echo ============================================================================
hledger -f "%JOURNAL%" bal -VDTsS --drop=1 -p "2026/9/1 to 2026/9/3" -X $

echo.
echo ============================================================================
echo 6. ASSET ACCOUNTS (2026) - COST BASIS CONVERTED TO $
echo ============================================================================
hledger -f "%JOURNAL%" bal -BMTsS --drop=1 -p 2026 type:A -X $

echo.
echo ============================================================================
echo 7. INCOME STATEMENT (2026) - COST BASIS CONVERTED TO $
echo ============================================================================
hledger -f "%JOURNAL%" is -BMTsS --drop=1 -p 2026 -X $

@endlocal
@pause