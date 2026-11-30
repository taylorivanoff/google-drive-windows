; Startup + google-drive-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Drive" '"$INSTDIR\Google Drive.exe"'
  WriteRegStr HKCU "Software\Classes\google-drive-windows" "" "URL:Google Drive"
  WriteRegStr HKCU "Software\Classes\google-drive-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-drive-windows\shell\open\command" "" '"$INSTDIR\Google Drive.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Drive"
  DeleteRegKey HKCU "Software\Classes\google-drive-windows"
!macroend
