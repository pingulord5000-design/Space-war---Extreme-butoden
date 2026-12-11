@echo off
cls
setlocal
set "ACTIONS=explore inspect"


set /a number=%RANDOM% %% 2 + 1


for %%A in (%ACTIONS%) do echo - %%A
endlocal
exit /b