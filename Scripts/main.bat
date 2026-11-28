@echo off
cls
::--------------------------------------------------------------------
::variables and setup when starting a new game
SET return_to=main
SET location= Earth
SET score= 0
SET dialogue_id= intro
::--------------------------------------------------------------------
::start
set "spacewar_tempfiles=%TEMP%\%~n0"
if not exist "%spacewar_tempfiles%" mkdir "%spacewar_tempfilestempdir%"
echo Hello> "%spacewar_tempfiles%\message.txt"
type "%spacewar_tempfiles%\message.txt"

title ULTIMATE SPACE WAR GRAND EXTREME BUTODEN BATTLE OF 3 WORLDS AND FOUR FACTIONS AND 5 SUPREME LEADERS 2 REMASTERED SECONDCOMMING 2 2
echo Penguinos game studio
echo all rights 
echo.
echo Welcome!  Write h for help when in game!
Pause
GOTO %return_to%
::--------------------------------------------------------------------
::--------------------------------------------------------------------
::yes or no choice

:confirm_prompt
SET choice=
SET selection =
SET /p choice=Confirm[Y/n]: 
IF NOT '%choice%'=='' SET choice=%choice:~0,1%
IF /i '%choice%'=='Y' GOTO yes
IF /i '%choice%'=='N' GOTO no
IF '%choice%'=='' GOTO no
ECHO "%choice%" is not valid
ECHO.
PAUSE
clsreserved
GOTO confirm_prompt

:yes
set selection=True
IF "%action%" == "return_to_menu" exit /b

:no
GOTO %return_to%

::--------------------------------------------------------------------
::basic universal commands
:Check_universal_commands
IF /i "%INPUT%"=="" goto mainloop_stage3
IF /i "%INPUT%"=="h" goto help
IF /i "%INPUT%"=="help" goto help
IF /i "%INPUT%"=="b" goto %return_to%
IF /i "%INPUT%"=="back" goto %return_to%

GOTO %return_to%
::--------------------------------------------------------------------
:dialogue
IF dialogue_id==intro type /i "..\Resources\Dialogue\intro.txt" && set dialogue_id = ""

pause
set dialogue_id= nothing
::--------------------------------------------------------------------
:combat
cls 
ECHO The epic battle beggins!
::--------------------------------------------------------------------
::main loop
:main

:mainloop_stage1
cls
echo You are currently located on%location%
echo Your current choices are:%choices%

:mainloop_stage2
set /p INPUT="> "
IF /i "%INPUT%"=="" goto mainloop_stage3
call "%~dp0Functions\universal_commands.bat"
IF /i "%INPUT%"=="b" goto %return_to%
IF /i "%INPUT%"=="back" goto %return_to%
IF /i "%INPUT%"=="exit" goto confirm_prompt set return_to="mainloop_stage2" && SET action=return_to_menu
IF /i "%INPUT%"=="wait" echo "You wait." && pause && goto mainloop_stage3 
cls
echo Unknown command: %INPUT%
pause
GOTO mainloop_stage2

:mainloop_stage3
GOTO dialogue

GOTO main
