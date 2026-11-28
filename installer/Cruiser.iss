#define AppName "Cruiser"
#define AppVersion "0.1.0"

[Setup]
AppId={{807EBB24-AB2F-4528-B4E7-1D07C45C69D5}
AppName={#AppName}
AppVersion={#AppVersion}
DefaultDirName={localappdata}\Programs\Cruiser
DefaultGroupName={#AppName}
PrivilegesRequired=lowest
OutputDir=..\build\installer
OutputBaseFilename=Cruiser-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "..\build\windows\Cruiser.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\windows\Cruiser.pck"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Cruiser"; Filename: "{app}\Cruiser.exe"

[Run]
Filename: "{app}\Cruiser.exe"; Description: "Cruiser starten"; Flags: nowait postinstall skipifsilent
