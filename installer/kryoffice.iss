; KRYOFFICE Windows installer (Inno Setup 6). ISCC /DStage=<built folder> /O<outdir> installer\kryoffice.iss
[Setup]
AppId={{6B0E3C4A-7D1F-4B59-9C2E-4A7F1E5D8B21}
AppName=KRYOFFICE
AppVersion=10.0.0
AppPublisher=KRYVONIX
AppPublisherURL=https://kryvonix.in
DefaultDirName={autopf}\KRYOFFICE
DefaultGroupName=KRYOFFICE
DisableProgramGroupPage=yes
LicenseFile={#Stage}\LICENSE
OutputBaseFilename=kryoffice-setup
SetupIconFile=..\branding\windows\kryoffice.ico
UninstallDisplayIcon={app}\app.ico
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
Compression=lzma2
SolidCompression=yes
ChangesAssociations=yes
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"
Name: "assoc"; Description: "Offer KRYOFFICE for Office, OpenDocument and PDF files"

[Files]
Source: "{#Stage}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
Source: "..\branding\windows\*.ico"; DestDir: "{app}\icons"
Source: "{#Redist}"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Icons]
Name: "{group}\KRYOFFICE"; Filename: "{app}\KRYOFFICE.exe"; IconFilename: "{app}\icons\kryoffice.ico"
Name: "{group}\KRY Writer"; Filename: "{app}\KRY Writer.exe"; IconFilename: "{app}\icons\kryoffice-writer.ico"
Name: "{group}\KRY Sheets"; Filename: "{app}\KRY Sheets.exe"; IconFilename: "{app}\icons\kryoffice-sheets.ico"
Name: "{group}\KRY Slides"; Filename: "{app}\KRY Slides.exe"; IconFilename: "{app}\icons\kryoffice-slides.ico"
Name: "{group}\KRY PDF"; Filename: "{app}\KRY PDF.exe"; IconFilename: "{app}\icons\kryoffice-pdf.ico"
Name: "{autodesktop}\KRYOFFICE"; Filename: "{app}\KRYOFFICE.exe"; Tasks: desktopicon

[Registry]
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.writer"; ValueType: string; ValueName: ""; ValueData: "KRY Writer document"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.writer\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\icons\kryoffice-writer.ico"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.writer\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\KRYOFFICE.exe"" ""%1"""; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.sheets"; ValueType: string; ValueName: ""; ValueData: "KRY Sheets spreadsheet"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.sheets\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\icons\kryoffice-sheets.ico"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.sheets\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\KRYOFFICE.exe"" ""%1"""; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.slides"; ValueType: string; ValueName: ""; ValueData: "KRY Slides presentation"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.slides\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\icons\kryoffice-slides.ico"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.slides\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\KRYOFFICE.exe"" ""%1"""; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.pdf"; ValueType: string; ValueName: ""; ValueData: "KRY PDF document"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.pdf\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\icons\kryoffice-pdf.ico"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\KRYOFFICE.pdf\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\KRYOFFICE.exe"" ""%1"""; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "KRYOFFICE"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "KRYOFFICE office suite"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "KRYOFFICE"; ValueData: "Software\KRYVONIX\KRYOFFICE\Capabilities"; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.docx\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.writer"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".docx"; ValueData: "KRYOFFICE.writer"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.doc\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.writer"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".doc"; ValueData: "KRYOFFICE.writer"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.odt\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.writer"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".odt"; ValueData: "KRYOFFICE.writer"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.rtf\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.writer"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".rtf"; ValueData: "KRYOFFICE.writer"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.xlsx\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.sheets"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".xlsx"; ValueData: "KRYOFFICE.sheets"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.xls\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.sheets"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".xls"; ValueData: "KRYOFFICE.sheets"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.ods\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.sheets"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".ods"; ValueData: "KRYOFFICE.sheets"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.csv\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.sheets"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".csv"; ValueData: "KRYOFFICE.sheets"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.pptx\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.slides"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".pptx"; ValueData: "KRYOFFICE.slides"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.ppt\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.slides"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".ppt"; ValueData: "KRYOFFICE.slides"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.odp\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.slides"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".odp"; ValueData: "KRYOFFICE.slides"; Flags: uninsdeletekey; Tasks: assoc
Root: HKLM; Subkey: "Software\Classes\.pdf\OpenWithProgids"; ValueType: string; ValueName: "KRYOFFICE.pdf"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKLM; Subkey: "Software\KRYVONIX\KRYOFFICE\Capabilities\FileAssociations"; ValueType: string; ValueName: ".pdf"; ValueData: "KRYOFFICE.pdf"; Flags: uninsdeletekey; Tasks: assoc

[Run]
Filename: "{tmp}\vc_redist.x64.exe"; Parameters: "/install /quiet /norestart"; StatusMsg: "Installing Microsoft Visual C++ runtime..."
Filename: "{app}\KRYOFFICE.exe"; Description: "Start KRYOFFICE"; Flags: nowait postinstall skipifsilent
