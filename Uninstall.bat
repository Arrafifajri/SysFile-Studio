@echo off
chcp 65001 >nul
title Uninstall SysFile Studio
echo ============================================================
echo         MENGHAPUS INSTALASI SYSFILE STUDIO v2.0.0
echo ============================================================
echo.

set "INSTALL_DIR=%LOCALAPPDATA%\SysFileStudio"

echo [1/3] Menutup aplikasi jika masih berjalan...
taskkill /F /IM SysFileStudio.exe >nul 2>&1

echo [2/3] Menghapus shortcut Desktop, Start Menu, dan entri Windows Apps...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$desktop = Join-Path ([Environment]::GetFolderPath('Desktop')) 'SysFile Studio.lnk'; " ^
    "$startMenu = Join-Path ([Environment]::GetFolderPath('Programs')) 'SysFile Studio'; " ^
    "$reg = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SysFileStudio'; " ^
    "if (Test-Path $desktop) { Remove-Item -Force $desktop }; " ^
    "if (Test-Path $startMenu) { Remove-Item -Recurse -Force $startMenu }; " ^
    "if (Test-Path $reg) { Remove-Item -Recurse -Force $reg };"

echo [3/3] Menghapus file aplikasi dari %INSTALL_DIR%...
if exist "%INSTALL_DIR%" (
    cd /d "%TEMP%"
    rmdir /S /Q "%INSTALL_DIR%" >nul 2>&1
)

echo.
echo ============================================================
echo   [OK] SysFile Studio berhasil dihapus dari komputer ini.
echo ============================================================
pause
