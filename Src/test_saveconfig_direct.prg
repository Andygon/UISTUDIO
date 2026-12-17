#include "AppState.prg"

FUNCTION Main()
   GetAppState():LoadConfig()
   ? "LoadConfig returned"
   GetAppState():SaveConfig()
   ? "SaveConfig returned"
   IF File( GetAppState():cIniFile )
      ? "INI file created: " + GetAppState():cIniFile
   ELSE
      ? "INI file NOT created"
   ENDIF
   WAIT
RETURN 0