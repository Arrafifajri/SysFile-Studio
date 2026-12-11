@echo off
chcp 65001 >nul
title Installer SysFile Studio v2.0.0
echo ============================================================
echo        INSTALLER SYSFILE STUDIO v2.0.0 (WINDOWS)
echo     Virtual File System ^& Lossless Compression Suite
echo ============================================================
echo.

cd /d "%~dp0"

if not exist "app\SysFileStudio.exe" (
    echo [X] File "app\SysFileStudio.exe" tidak ditemukan!
    echo     Pastikan seluruh isi folder ini sudah diekstrak dari ZIP/GitHub.
    echo.
    pause
    exit /b 1
)

set "INSTALL_DIR=%LOCALAPPDATA%\SysFileStudio"
set "EXE_PATH=%INSTALL_DIR%\SysFileStudio.exe"
set "ICON_PATH=%INSTALL_DIR%\assets\app_icon.ico"
set "UNINST_PATH=%INSTALL_DIR%\Uninstall.bat"

echo [1/3] Menyalin file aplikasi ke %INSTALL_DIR%...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"
if not exist "%INSTALL_DIR%\assets" mkdir "%INSTALL_DIR%\assets"

copy /Y "app\SysFileStudio.exe" "%EXE_PATH%" >nul
if errorlevel 1 (
    echo [X] Gagal menyalin SysFileStudio.exe. Pastikan aplikasi tidak sedang berjalan.
    pause
    exit /b 1
)
copy /Y "assets\app_icon.ico" "%INSTALL_DIR%\assets\" >nul 2>&1
copy /Y "assets\app_icon.png" "%INSTALL_DIR%\assets\" >nul 2>&1
copy /Y "Uninstall.bat" "%UNINST_PATH%" >nul 2>&1
copy /Y "README.md" "%INSTALL_DIR%\" >nul 2>&1

echo [2/3] Membuat shortcut di Desktop dan Start Menu...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$ws = New-Object -ComObject WScript.Shell; " ^
    "$desktop = [Environment]::GetFolderPath('Desktop'); " ^
    "$startMenu = Join-Path ([Environment]::GetFolderPath('Programs')) 'SysFile Studio'; " ^
    "New-Item -ItemType Directory -Force -Path $startMenu | Out-Null; " ^
    "foreach ($lnkPath in @((Join-Path $desktop 'SysFile Studio.lnk'), (Join-Path $startMenu 'SysFile Studio.lnk'))) { " ^
    "  $sc = $ws.CreateShortcut($lnkPath); " ^
    "  $sc.TargetPath = $env:EXE_PATH; " ^
    "  $sc.WorkingDirectory = $env:INSTALL_DIR; " ^
    "  $sc.IconLocation = $env:ICON_PATH; " ^
    "  $sc.Description = 'SysFile Studio - Virtual File System & Compression Suite'; " ^
    "  $sc.Save(); " ^
    "}; " ^
    "$un = $ws.CreateShortcut((Join-Path $startMenu 'Uninstall SysFile Studio.lnk')); " ^
    "$un.TargetPath = $env:UNINST_PATH; " ^
    "$un.WorkingDirectory = $env:INSTALL_DIR; " ^
    "$un.Save();"

echo [3/3] Mendaftarkan aplikasi di Windows Installed Apps...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$reg = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SysFileStudio'; " ^
    "New-Item -Path $reg -Force | Out-Null; " ^
    "Set-ItemProperty -Path $reg -Name 'DisplayName' -Value 'SysFile Studio'; " ^
    "Set-ItemProperty -Path $reg -Name 'DisplayVersion' -Value '2.0.0'; " ^
    "Set-ItemProperty -Path $reg -Name 'Publisher' -Value 'Proyek Sistem Berkas'; " ^
    "Set-ItemProperty -Path $reg -Name 'DisplayIcon' -Value $env:ICON_PATH; " ^
    "Set-ItemProperty -Path $reg -Name 'InstallLocation' -Value $env:INSTALL_DIR; " ^
    "Set-ItemProperty -Path $reg -Name 'UninstallString' -Value ('\"' + $env:UNINST_PATH + '\"'); " ^
    "Set-ItemProperty -Path $reg -Name 'NoModify' -Value 1 -Type DWord; " ^
    "Set-ItemProperty -Path $reg -Name 'NoRepair' -Value 1 -Type DWord;"

echo.
echo ============================================================
echo   [OK] INSTALASI SYSFILE STUDIO BERHASIL!
echo   Aplikasi dapat dibuka dari:
echo   - Ikon "SysFile Studio" di Desktop
echo   - Start Menu ^> SysFile Studio
echo ============================================================
echo.
set /p "RUN_NOW=Jalankan SysFile Studio sekarang? (Y/N): "
if /I "%RUN_NOW%"=="Y" (
    start "" "%EXE_PATH%"
)
exit /b 0
