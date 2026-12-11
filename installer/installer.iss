; installer.iss - Skrip Inno Setup untuk membuat Setup_SysFileStudio_v2.0.exe
; Cara pakai (opsional):
; 1. Install Inno Setup (https://jrsoftware.org/isinfo.php)
; 2. Buka file installer.iss ini di Inno Setup Compiler
; 3. Klik Build -> Compile untuk menghasilkan installer\Output\Setup_SysFileStudio_v2.0.exe

#define MyAppName "SysFile Studio"
#define MyAppVersion "2.0.0"
#define MyAppPublisher "Proyek Sistem Berkas"
#define MyAppExeName "SysFileStudio.exe"

[Setup]
AppId={{8E2C61B0-9D4A-4A56-B9C2-731E4F2A8801}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=Output
OutputBaseFilename=Setup_SysFileStudio_v2.0
SetupIconFile=..\assets\app_icon.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Buat shortcut di Desktop"; GroupDescription: "Shortcut Tambahan:"

[Files]
Source: "..\app\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\app_icon.ico"; DestDir: "{app}\assets"; Flags: ignoreversion
Source: "..\assets\app_icon.png"; DestDir: "{app}\assets"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\assets\app_icon.ico"
Name: "{group}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\assets\app_icon.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Jalankan {#MyAppName} sekarang"; Flags: nowait postinstall skipifsilent
