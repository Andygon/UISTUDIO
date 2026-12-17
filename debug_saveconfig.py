with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Add debug at start of SaveConfig
old = """METHOD SaveConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL i
   LOCAL cProjectPath := ""
   LOCAL cContent := ""
   LOCAL hFile
   LOCAL hTest
   
   // Debug: write test file to verify SaveConfig is called
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_saveconfig_debug.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
      FWrite( hTest, "cIniFile: " + cIni + CRLF )
      FClose( hTest )
   ENDIF"""

new = """METHOD SaveConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL i
   LOCAL cProjectPath := ""
   LOCAL cContent := ""
   LOCAL hFile
   LOCAL hTest
   
   // Debug: write test file to verify SaveConfig is called
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_saveconfig_debug.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
      FWrite( hTest, "cIniFile: " + cIni + CRLF )
      FClose( hTest )
   ENDIF"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')