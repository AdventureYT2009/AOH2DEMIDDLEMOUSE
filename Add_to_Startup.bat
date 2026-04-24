@echo off
set "startup=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "target=%~dp0Middle_mouse_for_AoH_2_DE.exe"
set "shortcut=%startup%\Middle_mouse_for_AoH2_DE.exe.lnk"

powershell -NoProfile -ExecutionPolicy Bypass ^
$ws = New-Object -ComObject WScript.Shell; ^
$s = $ws.CreateShortcut('%shortcut%'); ^
$s.TargetPath = '%target%'; ^
$s.WorkingDirectory = '%~dp0'; ^
$s.Save()

echo Added to Startup successfully.
pause