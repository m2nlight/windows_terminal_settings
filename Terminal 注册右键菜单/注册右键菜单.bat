@echo off
net session >nul 2>&1 || start "" powershell "start-process '%~s0' -verb runas" && goto :eof

pushd "%~dp0"

rem https://github.com/microsoft/terminal/blob/main/res/terminal.ico
if exist terminal.ico copy /y terminal.ico "%LOCALAPPDATA%\terminal.ico"
reg.exe add "HKCR\Directory\Background\shell\wt" /f /ve /d "Windows Terminal"
reg.exe add "HKCR\Directory\Background\shell\wt" /f /v "Icon" /t REG_SZ /d "\"%%LOCALAPPDATA%%\terminal.ico\""
rem reg.exe add "HKCR\Directory\Background\shell\wt" /f /v "Extended" /t REG_SZ /d ""
reg.exe add "HKCR\Directory\Background\shell\wt\command" /f /ve /t REG_EXPAND_SZ /d "\"%%LOCALAPPDATA%%\Microsoft\WindowsApps\wt.exe\""

popd
