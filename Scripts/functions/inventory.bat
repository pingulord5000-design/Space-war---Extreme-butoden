@echo off

setlocal EnableExtensions EnableDelayedExpansion

set "FILE=%~dp0inventory.txt"
set "TEMP=%~dp0inventory.tmp"

:MENU
cls
echo inventory
echo ===============================================
echo.

if not exist "%FILE%" (
    echo Your inventory is empty.
    goto EXIT
)

set "COUNT=0"

for /f "usebackq tokens=1,* delims=|" %%A in ("%FILE%") do (
    if %%B GTR 0 (
        echo %%A x%%B
        set /a COUNT+=1
    )
)

if "!COUNT!"=="0" echo Your inventory is empty.

echo.
echo ==============================
echo Type an item name to use it.
echo Type Q to exit.
echo.

set "ITEM="
set /p "ITEM=Item: "

if not defined ITEM goto MENU
if /i "!ITEM!"=="Q" goto EXIT

call :USE_ITEM "!ITEM!"

echo.
pause
goto MENU


:USE_ITEM
set "TARGET=%~1"
set "FOUND=0"
set "USED=0"

(
    for /f "usebackq tokens=1,* delims=|" %%A in ("%FILE%") do (

        if /i "%%A"=="!TARGET!" (
            set "FOUND=1"

            if %%B GTR 0 (
                set /a NEWQTY=%%B-1
                set "USED=1"

                if !NEWQTY! GTR 0 (
                    echo(%%A^|!NEWQTY!
                )
            ) else (
                echo(%%A^|%%B
            )
        ) else (
            echo(%%A^|%%B
        )
    )
) > "%TEMP%"

if "!FOUND!"=="0" (
    echo Item not found!
    del "%TEMP%" 2>nul
    exit /b
)

if "!USED!"=="0" (
    echo You don't have any of that item!
    del "%TEMP%" 2>nul
    exit /b
)

move /y "%TEMP%" "%FILE%" >nul

echo You used one !TARGET!!

exit /b


:EXIT
del "%TEMP%" 2>nul
endlocal
exit /b

pause
exit /b