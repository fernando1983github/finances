@echo off
chcp.com 65001
hledger -f ~/master.journal bal -MTsS --drop=1 -p 2026 --value=now,$ --chart
hledger -f ~/master.journal is -BMTsS --drop=1 -p 2026 --chart

REM hledger -f ~/master.journal bal -MTsS --drop=1 -p 2026 --value=now,$ --chart=grouped
REM hledger -f ~/master.journal is -BMTsS --drop=1 -p 2026 --chart=grouped

REM hledger -f ~/master.journal bal -MTsS --drop=1 -p 2026 --value=now,$ --chart=net
REM hledger -f ~/master.journal is -BMTsS --drop=1 -p 2026 --chart=net
chcp.com 850