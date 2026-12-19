!include "LogicLib.nsh"

; Add the install directory to the system PATH so "sin" works in a terminal.
!macro customInstall
  ReadRegStr $0 HKLM "SYSTEM\CurrentControlSet\Control\Session Manager\Environment" "Path"
  StrCpy $1 ";$0;"
  StrLen $2 $1
  StrLen $3 "$INSTDIR"
  IntOp $8 $3 + 2
  StrCpy $4 0
  StrCpy $7 0
  ${Do}
    IntOp $5 $4 + $8
    ${If} $5 > $2
      ${Break}
    ${EndIf}
    StrCpy $6 $1 $8 $4
    ${If} $6 == ";$INSTDIR;"
      StrCpy $7 1
      ${Break}
    ${EndIf}
    IntOp $4 $4 + 1
  ${Loop}
  ${If} $7 == 0
    ${If} $0 == ""
      StrCpy $0 "$INSTDIR"
    ${Else}
      StrCpy $0 "$0;$INSTDIR"
    ${EndIf}
    WriteRegExpandStr HKLM "SYSTEM\CurrentControlSet\Control\Session Manager\Environment" "Path" "$0"
    SendMessage 0xFFFF 0x001A 0 "STR:Environment" /TIMEOUT=5000
  ${EndIf}
!macroend

; Remove the install directory from the system PATH on uninstall.
!macro customUnInstall
  ReadRegStr $0 HKLM "SYSTEM\CurrentControlSet\Control\Session Manager\Environment" "Path"
  StrCpy $1 ";$0;"
  StrLen $2 $1
  StrLen $3 "$INSTDIR"
  IntOp $8 $3 + 2
  StrCpy $4 0
  StrCpy $7 ""
  ${Do}
    IntOp $5 $4 + $8
    ${If} $5 > $2
      ${Break}
    ${EndIf}
    StrCpy $6 $1 $8 $4
    ${If} $6 == ";$INSTDIR;"
      StrCpy $7 $4
      ${Break}
    ${EndIf}
    IntOp $4 $4 + 1
  ${Loop}
  ${If} $7 != ""
    IntOp $9 $7 + $3
    IntOp $9 $9 + 1
    StrCpy $5 $1 $7
    StrCpy $6 $1 $2 $9
    StrCpy $1 "$5$6"
    StrLen $2 $1
    ${If} $2 > 1
      IntOp $2 $2 - 2
      StrCpy $1 $1 $2 1
    ${Else}
      StrCpy $1 ""
    ${EndIf}
    WriteRegExpandStr HKLM "SYSTEM\CurrentControlSet\Control\Session Manager\Environment" "Path" "$1"
    SendMessage 0xFFFF 0x001A 0 "STR:Environment" /TIMEOUT=5000
  ${EndIf}
!macroend
