; Inno Setup script for the Windows installer. Built by .github/workflows/release.yml.
#define AppVersion GetEnv("SPHERE_VERSION")
#define Art "..\plugin\build\SphereVisualizer_artefacts\Release"

[Setup]
AppId={{8F3C2A51-7E4B-4C1D-9A6E-5D2B1F0C7A93}
AppName=Sphere Visualizer
AppVersion={#AppVersion}
AppPublisher=Sphere Audio
DefaultDirName={autopf}\Sphere Visualizer
DefaultGroupName=Sphere Visualizer
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=SphereVisualizer-{#AppVersion}-Windows-Setup
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName=Sphere Visualizer

[Types]
Name: "full"; Description: "Plugin and standalone app"
Name: "custom"; Description: "Choose"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin (Ableton Live, FL Studio, Cubase, Reaper, Studio One, Bitwig)"; Types: full custom
Name: "app"; Description: "Standalone app (load a song and render videos without a DAW)"; Types: full custom

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Components: app

[Files]
Source: "{#Art}\VST3\Sphere Visualizer.vst3\*"; DestDir: "{commoncf64}\VST3\Sphere Visualizer.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "{#Art}\Standalone\Sphere Visualizer.exe"; DestDir: "{app}"; Flags: ignoreversion; Components: app

[Icons]
Name: "{group}\Sphere Visualizer"; Filename: "{app}\Sphere Visualizer.exe"; Components: app
Name: "{autodesktop}\Sphere Visualizer"; Filename: "{app}\Sphere Visualizer.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Sphere Visualizer.exe"; Description: "Open Sphere Visualizer"; Flags: nowait postinstall skipifsilent; Components: app
