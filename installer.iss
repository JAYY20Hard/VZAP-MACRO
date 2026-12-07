; Inno Setup script -> VZP Macro Setup.exe  (compile with Inno Setup 6 after building dist\VZP Macro)
[Setup]
AppName=VZP Macro
AppVersion=1.0
AppPublisher=VZP
DefaultDirName={autopf}\VZP Macro
DefaultGroupName=VZP Macro
OutputDir=installer
OutputBaseFilename=VZP Macro Setup
SetupIconFile=assets\vzp_macro.ico
UninstallDisplayIcon={app}\VZP Macro.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequiredOverridesAllowed=dialog

[Tasks]
Name: "desktopicon"; Description: "Create a desktop icon"; Flags: checkedonce

[Files]
Source: "dist\VZP Macro\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\VZP Macro"; Filename: "{app}\VZP Macro.exe"
Name: "{group}\Uninstall VZP Macro"; Filename: "{uninstallexe}"
Name: "{autodesktop}\VZP Macro"; Filename: "{app}\VZP Macro.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\VZP Macro.exe"; Description: "Launch VZP Macro"; Flags: nowait postinstall skipifsilent
