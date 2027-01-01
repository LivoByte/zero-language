@echo off
rem usage: zero program.zero    makes program.exe in this folder
setlocal
rem only names ending in .zero: the .exe is named after the file without it
if /i not "%~x1"==".zero" (echo usage: zero program.zero & echo The file name must end in .zero & exit /b 1)
if not exist "%~1" (echo usage: zero program.zero & exit /b 1)
set "work=%TEMP%\zero%RANDOM%%RANDOM%"
mkdir "%work%"
copy /y "%~dp1*.zero" "%work%" >nul
mkdir "%work%\zerolib"
copy /y "%~dp0zerolib\*.zero" "%work%\zerolib" >nul
copy /y "%~f1" "%work%\input.zero" >nul
pushd "%work%"
"%~dp0bin\zc.exe"
popd
set "status=1"
if exist "%work%\a.exe" copy /y "%work%\a.exe" "%~n1.exe" >nul && set "status=0"
if "%status%"=="0" echo made %~n1.exe
rmdir /s /q "%work%"
exit /b %status%
