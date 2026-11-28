@echo off
IF /i "%INPUT%"=="h" call "%~dp0help.bat"
IF /i "%INPUT%"=="help" call "%~dp0help.bat"
IF /i "%INPUT%"=="b" set action=back
IF /i "%INPUT%"=="back" set action=back
exit /b