@echo off
setlocal EnableDelayedExpansion
title TERMINAL BREACH
color 0A

set "_tg=X"
set "_cn=0"
set "_au=0"
set "_lv=1"

:boot
cls
echo [BOOT] Initializing kernel...
ping localhost -n 2 >nul
echo [BOOT] Loading exploit modules...
ping localhost -n 2 >nul
echo [BOOT] Establishing secure interface...
ping localhost -n 2 >nul
cls

:main
echo.
set /p "_c=[lvl!_lv!@root]# "
set "_c=!_c:~0,25!"

if /i "!_c!"=="help" goto h
if /i "!_c!"=="scan" goto s
if /i "!_c!"=="connect" goto c
if /i "!_c!"=="ls" goto l
if /i "!_c!"=="bruteforce" goto b
if /i "!_c!"=="exploit" goto e
if /i "!_c!"=="whoami" echo root & goto main
if /i "!_c!"=="clear" cls & goto main
if /i "!_c!"=="exit" exit

echo [ERR] Unknown command
goto main

:h
echo.
echo ==== COMMAND LIST ====
echo scan        - find targets
echo connect     - connect to target
echo bruteforce  - attempt login crack
echo exploit     - escalate privileges
echo ls          - list files
echo whoami      - show user
echo clear       - clear screen
echo exit        - quit
goto main

:s
echo.
echo [SCAN] Searching network...
for /l %%a in (1,1,3) do (
    set /a "_r=!random! %% 255"
    <nul set /p=Scanning 192.168.0.!_r!... 
    ping localhost -n 2 >nul
    echo FOUND
)
set "_tg=192.168.0.!_r!"
echo [SCAN] Target locked: !_tg!
goto main

:c
if "!_tg!"=="X" (
    echo [ERR] No target
    goto main
)
echo.
echo [NET] Connecting to !_tg! ...
call :bar 20
set "_cn=1"
echo [OK] Connected
goto main

:b
if "!_cn!"=="0" (
    echo [ERR] Not connected
    goto main
)
echo.
echo [CRACK] Starting bruteforce...
call :bar 25
set /a "_luck=%random% %% 2"
if "!_luck!"=="0" (
    echo [FAIL] Access denied
) else (
    echo [SUCCESS] Password found
    set "_au=1"
)
goto main

:e
if "!_au!"=="0" (
    echo [ERR] Need credentials
    goto main
)
echo.
echo [EXPLOIT] Injecting payload...
call :bar 30
echo [ROOT] Privileges escalated
set /a "_lv+=1"
goto main

:l
if "!_cn!"=="0" (
    echo [ERR] Not connected
    goto main
)
echo.
echo ==== FILE SYSTEM ====
if "!_au!"=="0" (
    echo /public/readme.txt
    echo /logs/traffic.log
) else (
    echo /root/passwords.txt
    echo /root/keys.db
    echo /sys/kernel.dll
)
echo =====================
goto main


:bar
set "_max=%1"
set "_i=0"
:barloop
set /a "_i+=1"
<nul set /p=#
ping localhost -n 1 >nul
if !_i! LSS !_max! goto barloop
echo.
exit /b