@echo off
set "selection="
SET previous_input="%INPUT%"
cls
:confirm_prompt
SET choice=
ECHO %previous_input%
SET /p choice=Confirm[Y/n]: 
IF /i "%choice:~0,1%"=="Y" GOTO yes
IF /i "%choice:~0,1%"=="N" GOTO no
cls
ECHO "%choice%" is not valid
ECHO.
pause
cls
GOTO confirm_prompt

:yes
SET "selection=True"
exit /b

:no
SET "selection=False"
exit /b