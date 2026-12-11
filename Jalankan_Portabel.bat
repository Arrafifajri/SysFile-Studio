@echo off
cd /d "%~dp0"

if not exist "app\SysFileStudio.exe" (
    echo [X] File "app\SysFileStudio.exe" tidak ditemukan!
    echo     Pastikan seluruh folder sudah diekstrak dengan lengkap.
    pause
    exit /b 1
)

start "" "%~dp0app\SysFileStudio.exe"
exit /b 0
