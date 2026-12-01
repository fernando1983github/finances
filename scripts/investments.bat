@echo off

echo 2026

echo View the Cost on its own, To verify what you originally paid
hledger -f ~\master.journal balance assets:bank:hsbc:invst -B
echo.
echo View the Market Value on its own (Recommended)
hledger -f ~\master.journal balance assets:bank:hsbc:invst -V
echo.
echo How much money did you gain on paper?
hledger -f ~\master.journal balance assets:bank:hsbc:invst --gain
echo.

echo.
echo.

echo EUR
echo View the Cost on its own, To verify what you originally paid
hledger -f ~\master.journal balance assets:schneider:invst:company_plan -B
echo View the Market Value on its own (Recommended)
hledger -f ~\master.journal balance assets:schneider:invst:company_plan -V
echo.
echo How much money did you gain on paper?
hledger -f ~\master.journal balance assets:schneider:invst:company_plan --gain -X EUR
echo.

echo pesos
:: -X $ (--value=end,$): Converts using the market price at the end of the report period (or latest available price).
:: --value=then,$: Converts each posting/lot using the market price on that transaction's own date (P directives on/before that date, or inferred transaction prices if --infer-market-prices is used).

:: Cost (-B --value=then,$): Reflects what each EUR buy/lot was worth in $ (MXN) on its own transaction date.
:: Market Value (-V -X $): Reflects current EUR holdings valued at the current/latest $ price.
:: Paper Gain (--gain -X $): Still computes the gain in EUR first and converts that gain at the latest $ rate (-X $), so current MXN value minus historical MXN cost may differ slightly from --gain -X $ whenever the EUR/MXN rate moved since your purchases.
echo View the Cost on its own, To verify what you originally paid
hledger -f ~\master.journal balance assets:schneider:invst:company_plan -B --value=then,$
echo.
echo View the Market Value on its own (Recommended)
hledger -f ~\master.journal balance assets:schneider:invst:company_plan -V -X $
echo.
echo How much money did you gain on paper?
hledger -f ~\master.journal balance assets:schneider:invst:company_plan --gain -X $
::hledger -f ~\master.journal balance assets:schneider:investments:company_plan -b 2026-10-01 -e 2026-10-06 --gain -X EUR
::hledger -f ~\master.journal balance -DT assets:schneider:investments:company_plan -b 2026-10-01 -e 2026-10-12 --gain -X EUR
::hledger -f ~\master.journal balance -DT investments -b 2026-10-01 -e 2026-10-12 --gain -X EUR
::hledger -f ~\master.journal balance -3 --drop 1 -DTS investments -b 2026-10-02 -e 2026-10-12 --gain -X EUR
::hledger -f ~/master.journal bal -VMST liabilities --drop=1 -p 2026 -X $
::hledger -f ~/master.journal bal -2 -VMT --drop=1 -p 2026 -X $
echo.