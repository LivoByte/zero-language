@echo off
rem runs when a .zero file is double-clicked. The program is built in a
rem temporary folder, so no .exe is left next to your file.
setlocal
set "src=%~f1"
set "folder=%~dp1"
set "name=%~n1"
set "tmpdir=%TEMP%\zerorun%RANDOM%%RANDOM%"
mkdir "%tmpdir%"
if not exist "%tmpdir%" goto failed
pushd "%tmpdir%"
call "%~dp0zero.cmd" "%src%" >nul
if errorlevel 1 (
    rem build again to show the message
    call "%~dp0zero.cmd" "%src%"
    popd
    goto failed
)
popd
rem run it from your folder, so files it saves stay with your program
pushd "%folder%"
"%tmpdir%\%name%.exe"
popd
rmdir /s /q "%tmpdir%"
echo.
echo The program has ended.
pause
exit /b 0
:failed
rmdir /s /q "%tmpdir%" 2>nul
echo.
echo The program could not be run. See the message above.
pause
exit /b 1
