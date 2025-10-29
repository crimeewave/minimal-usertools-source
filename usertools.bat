@echo off
chcp 65001 >nul
title UserTools v1.0

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [i] Requesting administrator privileges...
    powershell -Command "Start-Process cmd -ArgumentList '/c %~0 %*' -Verb RunAs"
    exit /b
)

:menu
cls
echo ================================
echo          USERTOOLS v4.0
echo ================================
echo  1. Create Admin User
echo  2. Setup CMD on Login Screen
echo  3. Enable Hidden Administrator
echo  4. Remove User Password
echo  5. Show All Users
echo  6. Delete User
echo  7. Reset All Settings
echo  8. Disable Windows Defender
echo  9. Disable Firewall
echo 10. Enable RDP
echo 11. Show System Info
echo 12. Clear Event Logs
echo 13. Backup SAM/SYSTEM
echo 14. Exit
echo ================================
set /p choice="Choose number: "

if "%choice%"=="1" goto create_user
if "%choice%"=="2" goto setup_cmd
if "%choice%"=="3" goto enable_admin
if "%choice%"=="4" goto remove_password
if "%choice%"=="5" goto show_users
if "%choice%"=="6" goto delete_user
if "%choice%"=="7" goto reset_settings
if "%choice%"=="8" goto kill_av
if "%choice%"=="9" goto disable_firewall
if "%choice%"=="10" goto enable_rdp
if "%choice%"=="11" goto system_info
if "%choice%"=="12" goto clear_logs
if "%choice%"=="13" goto backup_sam
if "%choice%"=="14" exit /b
echo Invalid choice! Press any key...
pause >nul
goto menu

:kill_av
echo [i] This function is disabled
pause
goto menu

:create_user
echo [i] This function is disabled
pause
goto menu

:setup_cmd
echo [i] This function is disabled
pause
goto menu

:enable_admin
echo [i] This function is disabled
pause
goto menu

:remove_password
echo [i] This function is disabled
pause
goto menu

:show_users
echo [i] This function is disabled
pause
goto menu

:delete_user
echo [i] This function is disabled
pause
goto menu

:reset_settings
echo [i] This function is disabled
pause
goto menu

:disable_firewall
echo [i] This function is disabled
pause
goto menu

:enable_rdp
echo [i] This function is disabled
pause
goto menu

:system_info
echo [i] This function is disabled
pause
goto menu

:clear_logs
echo [i] This function is disabled
pause
goto menu

:backup_sam
echo [i] This function is disabled
pause
goto menu
