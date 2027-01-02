; Builds DialForge-Setup.exe from DialForge.exe: ISCC.exe installer.iss (Inno Setup 6)
#define Version GetStringFileInfo("DialForge.exe", "ProductVersion")
#define Id "D1A1F06E-5C0B-4E0B-9B7E-3F2A6C8D4E71"

[Setup]
; Never change the id: it is how setup finds an existing install.
AppId={{{#Id}}
AppName=DialForge
AppVersion={#Version}
AppPublisherURL=https://github.com/shadmanshaikh/dialforge
VersionInfoVersion={#Version}
; Installs for the current user, so Windows asks for no administrator password.
PrivilegesRequired=lowest
DefaultDirName={autopf}\DialForge
; Shows the folder on a first install. An update stays in the folder it is in.
DisableDirPage=auto
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
MinVersion=10.0
SetupIconFile=dialforge.ico
UninstallDisplayIcon={app}\DialForge.exe
WizardStyle=modern
OutputDir=.
OutputBaseFilename=DialForge-Setup

[Files]
Source: "DialForge.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "OFL.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\DialForge"; Filename: "{app}\DialForge.exe"

[Run]
Filename: "{app}\DialForge.exe"; Description: "Open DialForge"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup: Boolean;
var
  Key, Old, Dir: String;
begin
  Result := True;
  Key := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{{#Id}}_is1';
  if RegQueryStringValue(HKCU, Key, 'DisplayVersion', Old) and RegQueryStringValue(HKCU, Key, 'InstallLocation', Dir)
    and FileExists(Dir + 'DialForge.exe') then
    Result := SuppressibleMsgBox('DialForge ' + Old + ' is already installed in:' + #13#10 + Dir + #13#10#13#10 +
      'Do you want to replace it with version {#Version}? Your chats and settings are kept.', mbConfirmation, MB_YESNO, IDYES) = IDYES;
end;
