; Inno Setup in-place upgrade installer for iPhone Link
; Preserves existing Apple drivers/services, *.pairrecord, bins\, user_settings.json, wifi_state.json, and user data.

#ifndef SourceExe
  #define SourceExe "..\rust-v4\target\release\iphone-link-v4.exe"
#endif

#ifndef AppVersion
  #define AppVersion "4.0.0"
#endif

[Setup]
AppId={{8F6E2A19-4C7D-4A2B-9E31-5C0F7A1E8D24}
AppName=iPhone Link
AppVersion={#AppVersion}
AppPublisher=Catsarepro21
DefaultDirName={code:GetDefaultInstallDir}
DefaultGroupName=iPhone Link
UsePreviousAppDir=yes
DirExistsWarning=no
DisableProgramGroupPage=yes
CloseApplications=force
RestartApplications=no
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
OutputDir=dist
OutputBaseFilename=iPhone-Link-Setup
UninstallDisplayIcon={app}\iPhone Link.exe

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
; Update main executable in place without deleting or overwriting bins\, pairrecords, or settings JSONs
Source: "{#SourceExe}"; DestDir: "{app}"; DestName: "iPhone Link.exe"; Flags: ignoreversion
; If an existing install also launches via iphone-link-v4.exe, update it in place too
Source: "{#SourceExe}"; DestDir: "{app}"; DestName: "iphone-link-v4.exe"; Flags: ignoreversion; Check: ExistingV4ExePresent

[Icons]
Name: "{autoprograms}\iPhone Link"; Filename: "{app}\iPhone Link.exe"

[Run]
Filename: "{app}\iPhone Link.exe"; Description: "Launch iPhone Link"; Flags: nowait postinstall skipifsilent

[Code]
function GetDefaultInstallDir(Param: string): string;
var
  PfDir: string;
  LocalDir: string;
begin
  PfDir := ExpandConstant('{autopf}\iPhone Link');
  LocalDir := ExpandConstant('{localappdata}\Programs\iPhone Link');
  if DirExists(PfDir) then
    Result := PfDir
  else if DirExists(LocalDir) then
    Result := LocalDir
  else
    Result := PfDir;
end;

function ExistingV4ExePresent: Boolean;
begin
  Result := FileExists(ExpandConstant('{app}\iphone-link-v4.exe'));
end;
