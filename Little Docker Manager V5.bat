@echo off
setlocal EnableDelayedExpansion

:: ==========================================================
:: LITTLE DOCKER MANAGER v5.0.0 PRO EDITION
:: ==========================================================

chcp 65001 >nul
title Little Docker Manager v5.0.0

:: Colores ANSI
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "ROSA=%ESC%[95m" & set "CYAN=%ESC%[96m" & set "VERDE=%ESC%[92m"
set "AMARILLO=%ESC%[93m" & set "BLANCO=%ESC%[97m" & set "ROJO=%ESC%[91m"
set "GRIS=%ESC%[90m" & set "RESET=%ESC%[0m"

:: Comprobación Administrador
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo %ROJO%ERROR: EJECUTA EL SCRIPT COMO ADMINISTRADOR%RESET%
    pause & exit
)

:MENU
mode con cols=115 lines=50
call :REFRESH
cls
echo.
echo    %ROSA%██╗     ██╗████████╗████████╗██╗     ███████╗%RESET%
echo    %ROSA%██║     ██║╚══██╔══╝╚══██╔══╝██║     ██╔════╝%RESET%
echo    %ROSA%██║     ██║   ██║      ██║   ██║     █████╗  %RESET%
echo    %ROSA%██║     ██║   ██║      ██║   ██║     ██╔══╝  %RESET%
echo    %ROSA%███████╗██║   ██║      ██║   ███████╗███████╗%RESET%
echo    %ROSA%╚══════╝╚═╝   ╚═╝      ╚═╝   ╚══════╝╚══════╝%RESET%
echo.
echo    %CYAN%██████╗  ██████╗  ██████╗██╗  ██╗███████╗██████╗ %RESET%
echo    %CYAN%██╔══██╗██╔═══██╗██╔════╝██║ ██╔╝██╔════╝██╔══██╗%RESET%
echo    %CYAN%██║  ██║██║   ██║██║     █████╔╝ █████╗  ██████╔╝%RESET%
echo    %CYAN%██║  ██║██║   ██║██║     ██╔═██╗ ██╔══╝  ██╔══██╗%RESET%
echo    %CYAN%██████╔╝╚██████╔╝╚██████╗██║  ██╗███████╗██║  ██║%RESET%
echo    %CYAN%╚═════╝  ╚═════╝  ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝%RESET%
echo.
echo    %VERDE%███╗   ███╗ █████╗ ███╗   ██╗ █████╗  ██████╗ ██████╗ ███████╗%RESET%
echo    %VERDE%████╗ ████║██╔══██╗████╗  ██║██╔══██╗██╔════╝ ██╔════╝██╔══██╗%RESET%
echo    %VERDE%██╔████╔██║███████║██╔██╗ ██║███████║██║  ███╗█████╗  ██████╔╝%RESET%
echo    %VERDE%██║╚██╔╝██║██║  ██║██║╚██╗██║██║  ██║██║   ██║██╔══╝  ██╔══██╗%RESET%
echo    %VERDE%██║ ╚═╝ ██║██║  ██║██║ ╚████║██║  ██║╚██████╔╝███████╗██║  ██║%RESET%
echo    %VERDE%╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝%RESET%
echo.
echo =======================================================================
echo ^| KERNEL: 10.0+win ^| USER: %USERNAME% ^| DOCKER: !DOCKER_STATUS! 
echo =======================================================================
echo.
echo %CYAN%╔══════════════════════════════════╦══════════════════════════════════╗%RESET%
echo %CYAN%║        CONTROL PRINCIPAL         ║      LIMPIEZA Y MANTENIMIENTO    ║%RESET%
echo %CYAN%╠══════════════════════════════════╬══════════════════════════════════╣%RESET%
echo %CYAN%║%RESET% %VERDE%[01] Iniciar Docker%RESET%              %CYAN%║%RESET% [09] Limpiar Sistema             %CYAN%║%RESET%
echo %CYAN%║%RESET% %ROJO%[02] Detener Docker%RESET%              %CYAN%║%RESET% [10] Limpiar Volúmenes           %CYAN%║%RESET%
echo %CYAN%║%RESET% [03] Reiniciar Docker            %CYAN%║%RESET% [11] Limpiar Imágenes            %CYAN%║%RESET%
echo %CYAN%║%RESET% [04] Abrir Docker Desktop        %CYAN%║%RESET% [12] Ver Stats (CPU/RAM)         %CYAN%║%RESET%
echo %CYAN%╚══════════════════════════════════╩══════════════════════════════════╝%RESET%
echo %CYAN%╔══════════════════════════════════╦══════════════════════════════════╗%RESET%
echo %CYAN%║     GESTIÓN Y EMERGENCIA         ║             SISTEMA              ║%RESET%
echo %CYAN%╠══════════════════════════════════╬══════════════════════════════════╣%RESET%
echo %CYAN%║%RESET% [05] Ver Logs                    %CYAN%║%RESET% [13] Listar Contenedores         %CYAN%║%RESET%
echo %CYAN%║%RESET% %VERDE%[06] Forzar Inicio (Fix)         %CYAN%║%RESET% [14] Detener todos cont.         %CYAN%║%RESET%
echo %CYAN%║%RESET% %ROJO%[07] Forzar Detención            %CYAN%║%RESET% %ROSA%[15] Ver Versión Docker          %CYAN%║%RESET%
echo %CYAN%║%RESET% %ROSA%[08] Versión Detallada Docker    %CYAN%║%RESET% %ROSA%[16] Info Desarrollador          %CYAN%║%RESET%
echo %CYAN%╚══════════════════════════════════╩══════════════════════════════════╝%RESET%
echo.

set /p "opcion=Selecciona una opción [0/00: SALIR]: "

::(acepta 1, 01, 2, 02, etc.)
if "%opcion%"=="1" goto START
if "%opcion%"=="01" goto START

if "%opcion%"=="2" goto STOP
if "%opcion%"=="02" goto STOP

if "%opcion%"=="3" goto RESTART
if "%opcion%"=="03" goto RESTART

if "%opcion%"=="4" (start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe" & goto MENU)
if "%opcion%"=="04" (start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe" & goto MENU)

if "%opcion%"=="5" goto LOGS
if "%opcion%"=="05" goto LOGS

if "%opcion%"=="6" goto FIX
if "%opcion%"=="06" goto FIX

if "%opcion%"=="7" goto KILL
if "%opcion%"=="07" goto KILL

if "%opcion%"=="8" goto VER_VERSION_DET
if "%opcion%"=="08" goto VER_VERSION_DET

if "%opcion%"=="9" goto LIMPIAR_SISTEMA
if "%opcion%"=="09" goto LIMPIAR_SISTEMA

if "%opcion%"=="10" goto LIMPIAR_VOLUMENES
if "%opcion%"=="11" goto LIMPIAR_IMAGENES
if "%opcion%"=="12" goto VER_STATS
if "%opcion%"=="13" goto LISTAR_CONT
if "%opcion%"=="14" goto DETENER_TODOS
if "%opcion%"=="15" goto VER_VERSION
if "%opcion%"=="16" goto CREDENCIALES
goto MENU

:LIMPIAR_SISTEMA
cls
docker system prune -f
goto VOLVER

:LIMPIAR_VOLUMENES
cls
docker volume prune -f
goto VOLVER

:LIMPIAR_IMAGENES
cls
docker image prune -f
goto VOLVER

:VER_STATS
cls
docker stats
goto VOLVER

:LISTAR_CONT
cls
docker ps
goto VOLVER

:DETENER_TODOS
cls
for /f "tokens=*" %%i in ('docker ps -q') do docker stop %%i
goto VOLVER

:VER_VERSION
cls
docker --version
goto VOLVER

:VER_VERSION_DET
cls
docker version
goto VOLVER

:FIX
echo %VERDE%[!] Iniciando forzado...%RESET%
taskkill /f /im "Docker Desktop.exe" >nul 2>&1
net stop com.docker.service >nul 2>&1
net start com.docker.service >nul 2>&1
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
goto MENU

:KILL
echo %ROJO%[!] Forzando detención total...%RESET%
taskkill /f /im "Docker Desktop.exe" >nul 2>&1
taskkill /f /im "com.docker.service.exe" >nul 2>&1
net stop com.docker.service >nul 2>&1
pause & goto MENU

:START
echo %VERDE%[+] Iniciando Docker...%RESET%
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
timeout /t 5 >nul
goto MENU

:STOP
echo %ROJO%[-] Deteniendo Docker...%RESET%
taskkill /f /im "Docker Desktop.exe" >nul 2>&1
goto MENU

:RESTART
call :STOP
timeout /t 2 >nul
goto START

:LOGS
set /p "cont=Introduce ID del contenedor: "
docker logs %cont%
goto VOLVER

:VOLVER
echo.
echo Presione una tecla para volver...
pause >nul
goto MENU

:REFRESH
docker info >nul 2>&1
if %errorlevel% EQU 0 (set "DOCKER_STATUS=%VERDE%ONLINE%RESET%") else (set "DOCKER_STATUS=%ROJO%OFFLINE%RESET%")
exit /b

:CREDENCIALES
cls
echo.
echo    %CYAN%██╗     ██████╗ ███╗   ███╗%RESET%
echo    %CYAN%██║     ██╔══██╗████╗ ████║%RESET%
echo    %CYAN%██║     ██║  ██║██╔████╔██║%RESET%
echo    %CYAN%██║     ██║  ██║██║╚██╔╝██║%RESET%
echo    %CYAN%███████╗██████╔╝██║ ╚═╝ ██║%RESET%
echo    %CYAN%╚══════╝╚═════╝ ╚═╝     ╚═╝%RESET%
echo.
echo   %CYAN%┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓%RESET%
echo   %CYAN%┃%RESET% %BLANCO%^>^> INFO DEL DESARROLLADOR%RESET%                                     %CYAN%┃%RESET%
echo   %CYAN%┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛%RESET%
echo.
echo   %BLANCO%AUTOR:     %ROSA%@Ismael.1509%RESET%
echo   %BLANCO%GitHub:    %ROSA%@LittleDemon420%RESET%
echo   %BLANCO%GitHub:    %ROSA%https://github.com/littledemon420%RESET%
echo   %BLANCO%VERSIÓN:   %AMARILLO%5.2.4 Pro Edition%RESET%
echo   %BLANCO%ACADEMIA:  %AMARILLO%IFPS Puenteuropa - SMR1%RESET%
echo   %BLANCO%AÑO:       %CYAN%2025/2026%RESET%
echo.
echo   %CYAN%Este script ha sido diseñado para mantenimiento y optimizacion de Docker en sistemas Windows.%RESET%
echo.
echo Presione una tecla para volver...
pause >nul
goto MENU