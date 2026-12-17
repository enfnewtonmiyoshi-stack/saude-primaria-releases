Unicode True
!include "MUI2.nsh"
Name "NM Hub - Gestão DCNTs 10.2.4"
OutFile "NM-Hub-Gestao-DCNTs-Setup-10.2.4.exe"
InstallDir "$LOCALAPPDATA\Programs\saude-primaria-desktop"
InstallDirRegKey HKCU "Software\e75faa00-7583-5689-b2d0-9a93c91b74f4" "InstallLocation"
RequestExecutionLevel user
SetCompressor /SOLID lzma
VIProductVersion "10.2.4.0"
VIAddVersionKey "ProductName" "NM Hub - Gestão DCNTs"
VIAddVersionKey "ProductVersion" "10.2.4"
VIAddVersionKey "FileVersion" "10.2.4"
VIAddVersionKey "FileDescription" "Instalador de NM Hub - Gestão DCNTs"
VIAddVersionKey "LegalCopyright" "NMHealth"
!define MUI_WELCOMEPAGE_TEXT "Antes de atualizar, faça uma cópia de segurança dos dados e feche NM Hub - Gestão DCNTs, inclusive na bandeja do Windows. Os arquivos de dados serão mantidos."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\NM Hub - Gestão DCNTs.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "PortugueseBR"
Section
 SetShellVarContext current
 SetOutPath "$INSTDIR"
 IfFileExists "$INSTDIR\NM Hub - Gestão DCNTs.exe" 0 ready
 ClearErrors
 FileOpen $0 "$INSTDIR\NM Hub - Gestão DCNTs.exe" a
 IfErrors locked
 FileClose $0
 Goto ready
 locked:
 MessageBox MB_ICONSTOP|MB_OK "Feche NM Hub - Gestão DCNTs e tente novamente." /SD IDOK
 SetErrorLevel 2
 Abort
 ready:
 SetOverwrite on
 File /r "app\*.*"
 WriteUninstaller "$INSTDIR\Uninstall NM Hub - Gestão DCNTs.exe"
 WriteRegStr HKCU "Software\e75faa00-7583-5689-b2d0-9a93c91b74f4" "InstallLocation" "$INSTDIR"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "DisplayName" "NM Hub - Gestão DCNTs 10.2.4"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "DisplayVersion" "10.2.4"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "DisplayIcon" "$INSTDIR\NM Hub - Gestão DCNTs.exe"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "InstallLocation" "$INSTDIR"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "UninstallString" '"$INSTDIR\Uninstall NM Hub - Gestão DCNTs.exe" /currentuser'
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4" "Publisher" "NMHealth"
 CreateShortcut "$DESKTOP\NM Hub - Gestão DCNTs.lnk" "$INSTDIR\NM Hub - Gestão DCNTs.exe"
 CreateShortcut "$SMPROGRAMS\NM Hub - Gestão DCNTs.lnk" "$INSTDIR\NM Hub - Gestão DCNTs.exe"
SectionEnd
Section "Uninstall"
 SetShellVarContext current
 Delete "$DESKTOP\NM Hub - Gestão DCNTs.lnk"
 Delete "$SMPROGRAMS\NM Hub - Gestão DCNTs.lnk"
 !include "files.nsh"
 Delete "$INSTDIR\Uninstall NM Hub - Gestão DCNTs.exe"
 RMDir "$INSTDIR\locales"
 RMDir "$INSTDIR\resources"
 RMDir "$INSTDIR"
 DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\e75faa00-7583-5689-b2d0-9a93c91b74f4"
 DeleteRegValue HKCU "Software\e75faa00-7583-5689-b2d0-9a93c91b74f4" "InstallLocation"
SectionEnd
