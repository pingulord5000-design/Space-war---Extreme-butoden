@echo off

SET return_to=first_page

title Main menu

:first_page
cls
ECHO Main menu
ECHO ==========================================================
ECHO Write the commands down below to use them!
ECHO New game
ECHO Load game
ECHO Info
ECHO Help
ECHO Exit

set /p INPUT="> "
set selection=

IF /i "%INPUT%"=="New game" (
    set "action=new_game"
    call "%~dp0Functions\confirm.bat"
    IF /i "%selection%"=="True" goto start_game
)
IF /i "%INPUT%"=="Exit" (
    set "action=exit"
    call "%~dp0Functions\confirm.bat"
    IF /i "%selection%"=="True" exit
)
IF /i "%INPUT%"=="h" call "%~dp0help.bat"
IF /i "%INPUT%"=="help" call "%~dp0Functions\help.bat"
IF /i "%INPUT%"=="info" call "%~dp0Functions\info.bat"
IF /i "%INPUT%"=="load game" echo WIP

GOTO first_page

:start_game
call "%~dp0main.bat"
GOTO first_page
