@echo off
setlocal
set "from=%~dp0"
set "dest=%LOCALAPPDATA%\Zero"
if not exist "%from%bin\zc.exe" goto notextracted
if not exist "%dest%\bin" mkdir "%dest%\bin"
if not exist "%dest%\zerolib" mkdir "%dest%\zerolib"
copy /y "%from%bin\zc.exe" "%dest%\bin\" >nul || goto failed
copy /y "%from%zerolib\*.zero" "%dest%\zerolib\" >nul || goto failed
copy /y "%from%zero.cmd" "%dest%\" >nul || goto failed
copy /y "%from%run.cmd" "%dest%\" >nul || goto failed
reg add "HKCU\Software\Classes\.zero" /ve /d "ZeroProgram" /f >nul || goto failed
reg add "HKCU\Software\Classes\ZeroProgram" /ve /d "Zero program" /f >nul || goto failed
reg add "HKCU\Software\Classes\ZeroProgram\shell\open\command" /ve /d "\"%dest%\run.cmd\" \"%%1\"" /f >nul || goto failed
reg add "HKCU\Software\Classes\ZeroProgram\shell\edit\command" /ve /d "notepad.exe \"%%1\"" /f >nul || goto failed
rem forget an earlier "open .zero with..." choice, which would win over ours
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\.zero" /f >nul 2>&1
echo.
echo Zero is installed. Double-click any .zero file to run it.
echo.
pause
exit /b 0
:notextracted
echo Extract the whole zip first (right-click it, Extract All), then run install.cmd again.
pause
exit /b 1
:failed
echo Installing failed. Copy the text above and send it for help.
pause
exit /b 1
