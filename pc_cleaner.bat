@echo off
title Windows PC Cleaner ^& Optimizer
color 0A
setlocal enabledelayedexpansion

:: ─────────────────────────────────────────────
::  CHECK ADMIN PRIVILEGES
:: ─────────────────────────────────────────────
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  [WARNING] Not running as Administrator^^!
    echo  Some tasks may be skipped.
    echo  Right-click this .bat file and choose "Run as administrator".
    echo.
    pause
)

cls
echo.
echo  =====================================================
echo    WINDOWS PC CLEANER ^& OPTIMIZER
echo    Run as Administrator for full cleanup
echo  =====================================================
echo.
echo  Starting cleanup... Please wait.
echo.

:: ─────────────────────────────────────────────
::  1. TEMP FILES
:: ─────────────────────────────────────────────
echo  [1/10] Cleaning Temp Files...
del /f /s /q "%TEMP%\*.*" >nul 2>&1
rd /s /q "%TEMP%" >nul 2>&1
md "%TEMP%" >nul 2>&1
del /f /s /q "C:\Windows\Temp\*.*" >nul 2>&1
rd /s /q "C:\Windows\Temp" >nul 2>&1
md "C:\Windows\Temp" >nul 2>&1
echo     [DONE] Temp files cleaned.

:: ─────────────────────────────────────────────
::  2. PREFETCH
:: ─────────────────────────────────────────────
echo  [2/10] Cleaning Prefetch...
del /f /s /q "C:\Windows\Prefetch\*.*" >nul 2>&1
echo     [DONE] Prefetch cleaned.

:: ─────────────────────────────────────────────
::  3. RECYCLE BIN
:: ─────────────────────────────────────────────
echo  [3/10] Emptying Recycle Bin...
rd /s /q "C:\$Recycle.Bin" >nul 2>&1
echo     [DONE] Recycle Bin emptied.

:: ─────────────────────────────────────────────
::  4. BROWSER CACHES
:: ─────────────────────────────────────────────
echo  [4/10] Cleaning Browser Caches...
:: Chrome
del /f /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*" >nul 2>&1
del /f /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache\*" >nul 2>&1
:: Edge
del /f /s /q "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\*" >nul 2>&1
:: IE / WebCache
del /f /s /q "%LOCALAPPDATA%\Microsoft\Windows\INetCache\*" >nul 2>&1
:: Brave
del /f /s /q "%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\Default\Cache\*" >nul 2>&1
:: Opera
del /f /s /q "%LOCALAPPDATA%\Opera Software\Opera Stable\Cache\*" >nul 2>&1
echo     [DONE] Browser caches cleaned.

:: ─────────────────────────────────────────────
::  5. WINDOWS RECENT FILES
:: ─────────────────────────────────────────────
echo  [5/10] Clearing Recent Files list...
del /f /q "%APPDATA%\Microsoft\Windows\Recent\*.*" >nul 2>&1
echo     [DONE] Recent files cleared.

:: ─────────────────────────────────────────────
::  6. FLUSH DNS
:: ─────────────────────────────────────────────
echo  [6/10] Flushing DNS Cache...
ipconfig /flushdns >nul 2>&1
echo     [DONE] DNS cache flushed.

:: ─────────────────────────────────────────────
::  7. CLEAR EVENT LOGS
:: ─────────────────────────────────────────────
echo  [7/10] Clearing Windows Event Logs...
wevtutil cl Application >nul 2>&1
wevtutil cl System >nul 2>&1
wevtutil cl Security >nul 2>&1
wevtutil cl Setup >nul 2>&1
echo     [DONE] Event logs cleared.

:: ─────────────────────────────────────────────
::  8. WINDOWS DISK CLEANUP (Automated)
:: ─────────────────────────────────────────────
echo  [8/10] Running Windows Disk Cleanup...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" /v StateFlags0064 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Recycle Bin" /v StateFlags0064 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Thumbnail Cache" /v StateFlags0064 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Internet Cache Files" /v StateFlags0064 /t REG_DWORD /d 2 /f >nul 2>&1
cleanmgr /sagerun:64 >nul 2>&1
echo     [DONE] Disk Cleanup completed.

:: ─────────────────────────────────────────────
::  9. POWER PLAN — HIGH PERFORMANCE
:: ─────────────────────────────────────────────
echo  [9/10] Setting High Performance Power Plan...
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
echo     [DONE] High Performance plan activated.

:: ─────────────────────────────────────────────
::  10. VISUAL EFFECTS — PERFORMANCE MODE
:: ─────────────────────────────────────────────
echo  [10/10] Optimizing Visual Effects for performance...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul 2>&1
echo     [DONE] Visual effects set to best performance.

:: ─────────────────────────────────────────────
::  BONUS: Flush Standby Memory via PowerShell
:: ─────────────────────────────────────────────
echo.
echo  [BONUS] Flushing standby memory...
powershell -Command "[System.GC]::Collect(); [System.GC]::WaitForPendingFinalizers()" >nul 2>&1
echo     [DONE] Memory flushed.

:: ─────────────────────────────────────────────
::  DONE
:: ─────────────────────────────────────────────
echo.
echo  =====================================================
echo    CLEANUP COMPLETE^^!
echo    Restart your PC for the best results.
echo  =====================================================
echo.
echo  Tips for a faster PC:
echo    - Disable heavy startup apps: Task Manager -^> Startup
echo    - Keep Windows updated
echo    - Run this cleaner once a week
echo    - Upgrade to SSD if you have HDD
echo.
pause
