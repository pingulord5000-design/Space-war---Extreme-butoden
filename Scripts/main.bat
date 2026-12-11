@echo off
cls
::--------------------------------------------------------------------
::variables and setup when starting a new game
SET return_to=main
SET planet= Earth
SET location= tyrants_valley
SET score= 0
SET dialogue_id= intro
if not exist "%~dp0inventory\inventory.txt" (
    (
        echo Super juice^|2
        echo Sport drink^|2
        echo Cannonball^|10
    ) > "%~dp0inventory\inventory.txt"
)
GOTO game_start

:load_game
echo comming soon

exit /b
::--------------------------------------------------------------------
::start

:game_start
title ULTIMATE SPACE WAR GRAND EXTREME BUTODEN BATTLE OF 3 WORLDS AND FOUR FACTIONS AND 5 SUPREME LEADERS 2 REMASTERED SECONDCOMMING 2 2
echo Penguinos game studio
echo all rights 
echo.
echo Welcome!  Write h for help when in game!
pause
cls
type "%~dp0..\Resources\Dialogue\intro.txt
echo.
Pause
GOTO %return_to%
::--------------------------------------------------------------------

::--------------------------------------------------------------------
:combat
cls 
ECHO The epic battle beggins!
::--------------------------------------------------------------------
::main loop
:main

:mainloop_stage1
cls
echo You are currently located at%location%,%planet%
echo Your current available actions are:
call
call "%~dp0locations\%location%.bat"
IF /i "%INPUT%"=="" goto mainloop_stage1
call "%~dp0Functions\universal_commands.bat"
IF /i "%INPUT%"=="exit" set return_to="mainloop_stage1" && SET action=return_to_menu && exit /b
IF /i "%INPUT%"=="wait" echo "You wait." && pause && goto mainloop_stage1
cls
echo Unknown command: %INPUT%
pause
GOTO mainloop_stage1

:mainloop_stage2

GOTO main
