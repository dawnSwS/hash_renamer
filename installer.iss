#define MyAppName "Hash Renamer"
#define MyAppExeName "hash_renamer.exe"
#define MyAppPublisher "MyGitHubUser"

#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif

[Setup]
AppId={{326968ce-83cd-470c-b1a8-cc4d01ffff43}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes

OutputBaseFilename=HashRenamer_Setup
OutputDir=Output

Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64
SetupIconFile=app_icon.ico

[Languages]
; 改为默认不显示语言选择框，直接用英文或者自定义中文提示（此处保持默认，注册表内容我们手动汉化）
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "target\release\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
; ==========================================================================================
; 清理旧版本的注册表项 (防止出现双重菜单)
; ==========================================================================================
Root: HKCR; Subkey: "Directory\shell\{#MyAppName}"; Flags: uninsdeletekey deletekey
Root: HKCR; Subkey: "Directory\Background\shell\{#MyAppName}"; Flags: uninsdeletekey deletekey
Root: HKCR; Subkey: "*\shell\{#MyAppName}"; Flags: uninsdeletekey deletekey

; ==========================================================================================
; 1. 右键点击【单个文件】 (*) - 级联菜单
; ==========================================================================================
; 主菜单项 (父级)
Root: HKCR; Subkey: "*\shell\HashRenamerMenu"; ValueType: string; ValueName: "MUIVerb"; ValueData: "哈希重命名工具"; Flags: uninsdeletekey
Root: HKCR; Subkey: "*\shell\HashRenamerMenu"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\{#MyAppExeName}"; Flags: uninsdeletekey
; SubCommands="" 启用静态级联菜单 (需要 Windows 7+)
Root: HKCR; Subkey: "*\shell\HashRenamerMenu"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey

; --- 子菜单 1: 默认重命名 ---
Root: HKCR; Subkey: "*\shell\HashRenamerMenu\shell\cmd1"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名为 MD5 (保留后缀)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "*\shell\HashRenamerMenu\shell\cmd1\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey

; --- 子菜单 2: .txt 格式 ---
Root: HKCR; Subkey: "*\shell\HashRenamerMenu\shell\cmd2"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名为 MD5 (.txt后缀)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "*\shell\HashRenamerMenu\shell\cmd2\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"" --txt"; Flags: uninsdeletekey


; ==========================================================================================
; 2. 右键点击【文件夹图标】 (Directory) - 级联菜单
; ==========================================================================================
; 主菜单项 (父级)
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu"; ValueType: string; ValueName: "MUIVerb"; ValueData: "哈希重命名工具"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\{#MyAppExeName}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey

; --- 子菜单 1 ---
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu\shell\cmd1"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名文件夹内文件 (MD5)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu\shell\cmd1\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Flags: uninsdeletekey

; --- 子菜单 2 ---
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu\shell\cmd2"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名文件夹内文件 (.txt)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\shell\HashRenamerMenu\shell\cmd2\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"" --txt"; Flags: uninsdeletekey


; ==========================================================================================
; 3. 右键点击【文件夹内部空白处】 (Directory Background) - 级联菜单
; ==========================================================================================
; 主菜单项 (父级)
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu"; ValueType: string; ValueName: "MUIVerb"; ValueData: "哈希重命名工具"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\{#MyAppExeName}"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu"; ValueType: string; ValueName: "SubCommands"; ValueData: ""; Flags: uninsdeletekey

; --- 子菜单 1 ---
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu\shell\cmd1"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名当前目录下文件 (MD5)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu\shell\cmd1\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%V"""; Flags: uninsdeletekey

; --- 子菜单 2 ---
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu\shell\cmd2"; ValueType: string; ValueName: "MUIVerb"; ValueData: "重命名当前目录下文件 (.txt)"; Flags: uninsdeletekey
Root: HKCR; Subkey: "Directory\Background\shell\HashRenamerMenu\shell\cmd2\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%V"" --txt"; Flags: uninsdeletekey