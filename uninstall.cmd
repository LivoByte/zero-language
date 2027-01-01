@echo off
reg delete "HKCU\Software\Classes\ZeroProgram" /f >nul 2>&1
reg delete "HKCU\Software\Classes\.zero" /f >nul 2>&1
if exist "%LOCALAPPDATA%\Zero\bin\zc.exe" rmdir /s /q "%LOCALAPPDATA%\Zero"
echo Zero was removed. Your own .zero files were not touched.
pause
