@echo off
cls

IF dialogue_id==intro (
    cls
    type "%~dp0..\.\..\Resources\Dialogue\intro.txt
    echo.
    set dialogue_id= 
) 

pause
exit /b
