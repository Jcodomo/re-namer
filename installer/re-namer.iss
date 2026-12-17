; RE-Namer x64 installer (per user, no admin needed).
; Build: ISCC.exe re-namer.iss  (expects ..\build\RE-Namer.exe and ..\build\models\)

#define AppName "RE-Namer"
#define AppVersion "1.1.0"
#define AppExe "RE-Namer.exe"

[Setup]
AppId={{6E3B0C1A-9C2B-4F0E-8E8B-5A2D4F1C7A11}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Jcodomo
AppPublisherURL=https://github.com/Jcodomo/re-namer
DefaultDirName={localappdata}\Programs\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\dist
OutputBaseFilename=RE-Namer-{#AppVersion}-x64-setup
SetupIconFile=..\build\re-namer.ico
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Tasks]
Name: "menu"; Description: "Add RE-Namer to the File Explorer right-click menu (Rename, Quick rename, Open folder)"
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "..\build\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion
; OCR models go where the app looks for them; never overwrite ones already there.
Source: "..\build\models\*"; DestDir: "{%USERPROFILE}\LoanRenamer\models"; Flags: recursesubdirs createallsubdirs onlyifdoesntexist uninsneveruninstall

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Parameters: "--install-menu"; Flags: runhidden waituntilterminated; Tasks: menu; StatusMsg: "Adding right-click menu..."
Filename: "{app}\{#AppExe}"; Description: "Launch {#AppName}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{app}\{#AppExe}"; Parameters: "--uninstall-menu"; Flags: runhidden waituntilterminated; RunOnceId: "RemoveMenu"
