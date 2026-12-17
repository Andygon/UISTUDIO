with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove debug statements from ConnectEvents
content = content.replace(
    """// Debug: ConnectEvents called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents started at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug before bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug: ConnectEvents called
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "ConnectEvents started at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF
   
   // Debug before bResized
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "Before bResized at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

# Remove debug after each assignment
content = content.replace(
    """// Debug after bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after bResized
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After bResized at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after bQueryClose
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bvalid.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bValid at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after bValid
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bvalid.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After bValid at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after bLostFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_blostfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bLostFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after bLostFocus
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_blostfocus.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After bLostFocus at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after bGotFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bgotfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bGotFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after bGotFocus
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bgotfocus.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After bGotFocus at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug: ConnectEvents completed
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug: ConnectEvents completed
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

# Remove debug from Initialize
content = content.replace(
    """// Debug: write test file to verify Initialize is called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_initialize.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Initialize called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug: write test file to verify Initialize is called
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_initialize.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "Initialize called at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after CreateToolBar
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_toolbar.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateToolBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after CreateToolBar
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_toolbar.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After CreateToolBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after CreateStatusBar
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_statusbar.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateStatusBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after CreateStatusBar
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_statusbar.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After CreateStatusBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug after CreateLayout
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_layout.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateLayout at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug after CreateLayout
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_layout.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "After CreateLayout at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

# Remove debug from OnLostFocus
content = content.replace(
    """METHOD OnLostFocus() CLASS UIStudioMainWindow
   // Guardar configuración al perder foco (fallback si OnClose no se ejecuta)
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onlostfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnLostFocus called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   GetAppState():SaveConfig()
RETURN NIL""",
    """METHOD OnLostFocus() CLASS UIStudioMainWindow
   // Guardar configuración al perder foco (fallback si OnClose no se ejecuta)
   GetAppState():SaveConfig()
RETURN NIL"""
)

# Remove debug from OnClose
content = content.replace(
    """METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   // Debug: write test file to verify OnClose is called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnClose called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   FOR i := 1 TO Len( ::aOpenEditors )""",
    """METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   // Debug: write test file to verify OnClose is called
   // LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "OnClose called at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF
   
   FOR i := 1 TO Len( ::aOpenEditors )"""
)

# Remove debug from LoadConfig
content = content.replace(
    """// Debug: write test file to verify LoadConfig is called
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_start.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "LoadConfig started at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    // Debug: after file check
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_after_filecheck.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "After file check at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    // Debug: before File() check
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_before_filecheck.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "Before File() check at " + Time() + " cIni=" + cIni + CRLF )
       FClose( hTest )
    ENDIF""",
    """// Debug: write test file to verify LoadConfig is called
    // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_start.txt", 0 )
    // IF hTest >= 0
    //    FWrite( hTest, "LoadConfig started at " + Time() + CRLF )
    //    FClose( hTest )
    // ENDIF
    
    // Debug: after file check
    // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_after_filecheck.txt", 0 )
    // IF hTest >= 0
    //    FWrite( hTest, "After file check at " + Time() + CRLF )
    //    FClose( hTest )
    // ENDIF
    
    // Debug: before File() check
    // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_before_filecheck.txt", 0 )
    // IF hTest >= 0
    //    FWrite( hTest, "Before File() check at " + Time() + " cIni=" + cIni + CRLF )
    //    FClose( hTest )
    // ENDIF"""
)

content = content.replace(
    """// Debug: file not found
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_file_not_found.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "LoadConfig: file not found at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN .F.""",
    """// Debug: file not found
       // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_file_not_found.txt", 0 )
       // IF hTest >= 0
       //    FWrite( hTest, "LoadConfig: file not found at " + Time() + CRLF )
       //    FClose( hTest )
       // ENDIF
       RETURN .F."""
)

content = content.replace(
    """// Debug: empty file
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_empty.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "LoadConfig: file empty at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN .F.""",
    """// Debug: empty file
       // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_empty.txt", 0 )
       // IF hTest >= 0
       //    FWrite( hTest, "LoadConfig: file empty at " + Time() + CRLF )
       //    FClose( hTest )
       // ENDIF
       RETURN .F."""
)

# Remove debug from SaveConfig
content = content.replace(
    """// Debug: write test file to verify SaveConfig is called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_debug.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
      FWrite( hTest, "cIniFile: " + cIni + CRLF )
      FClose( hTest )
   ENDIF""",
    """// Debug: write test file to verify SaveConfig is called
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_debug.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
   //    FWrite( hTest, "cIniFile: " + cIni + CRLF )
   //    FClose( hTest )
   // ENDIF"""
)

content = content.replace(
    """// Debug: verify file was written
      LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_verify.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "INI file written at " + Time() + CRLF )
         FWrite( hTest, "File: " + ::cIniFile + CRLF )
         FWrite( hTest, "Bytes written: " + Str(Len(cContent)) + CRLF )
         FClose( hTest )
      ENDIF""",
    """// Debug: verify file was written
      // LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_verify.txt", 0 )
      // IF hTest >= 0
      //    FWrite( hTest, "INI file written at " + Time() + CRLF )
      //    FWrite( hTest, "File: " + ::cIniFile + CRLF )
      //    FWrite( hTest, "Bytes written: " + Str(Len(cContent)) + CRLF )
      //    FClose( hTest )
      // ENDIF"""
)

content = content.replace(
    """// Debug: file creation failed
      LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_failed.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "FCreate failed at " + Time() + CRLF )
         FWrite( hTest, "File: " + ::cIniFile + CRLF )
         FClose( hTest )
      ENDIF""",
    """// Debug: file creation failed
      // LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_failed.txt", 0 )
      // IF hTest >= 0
      //    FWrite( hTest, "FCreate failed at " + Time() + CRLF )
      //    FWrite( hTest, "File: " + ::cIniFile + CRLF )
      //    FClose( hTest )
      // ENDIF"""
)

# Remove debug from GetCmdOutput
content = content.replace(
    """FUNCTION GetCmdOutput( cCmd )
   LOCAL cTempFile := GetTempFileName( "uistudio_cmd_" )
   LOCAL cOutput := ""
   
   hb_Run( cCmd + " > " + cTempFile + " 2>&1" )
   cOutput := MemoRead( cTempFile )
   FErase( cTempFile )
   
RETURN cOutput""",
    """FUNCTION GetCmdOutput( cCmd )
   LOCAL cTempFile := GetTempFileName( "uistudio_cmd_" )
   LOCAL cOutput := ""
   
   hb_Run( cCmd + " > " + cTempFile + " 2>&1" )
   cOutput := MemoRead( cTempFile )
   FErase( cTempFile )
   
RETURN cOutput""")
# This one doesn't have debug, but let's check if there's any debug in GetCmdOutput

# Remove debug from uistudio.prg main function
content = content.replace(
    """// Debug: before GetAppState
hTest3 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_getappstate.txt", 0 )
IF hTest3 >= 0
   FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
   FClose( hTest3 )
ENDIF""",
    """// Debug: before GetAppState
// hTest3 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_getappstate.txt", 0 )
// IF hTest3 >= 0
//    FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
//    FClose( hTest3 )
// ENDIF"""
)

content = content.replace(
    """// Debug: after LoadConfig
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_loadconfig.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""",
    """// Debug: after LoadConfig
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_loadconfig.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF"""
)

content = content.replace(
    """// Debug: before CheckDependencies
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""",
    """// Debug: before CheckDependencies
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF"""
)

content = content.replace(
    """hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_checkdeps.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""",
    """// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace(
    """// Debug: before window creation
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_new.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "Before New() at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""",
    """// Debug: before window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace(
    """// Debug: after window creation
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_new.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After New() at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""",
    """// Debug: after window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

# Remove GetAppState debug
content = content.replace(
    """FUNCTION GetAppState()
   STATIC oInstance
   
   // Debug: write test file to verify GetAppState is called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_getappstate.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "GetAppState called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   IF oInstance == NIL
      oInstance := CUIAppState():New()
   ENDIF
RETURN oInstance""",
    """FUNCTION GetAppState()
   STATIC oInstance
   
   IF oInstance == NIL
      oInstance := CUIAppState():New()
   ENDIF
RETURN oInstance""")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')