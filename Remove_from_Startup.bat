@echo off
set "startup=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
del "%startup%\Middle_mouse_for_AoH2_DE.exe.lnk" /f /q
echo Removed from Startup.
pause