with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove debug from SaveConfig
content = content.replace("""// Debug: write test file to verify SaveConfig is called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_debug.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
      FWrite( hTest, "cIniFile: " + cIni + CRLF )
      FClose( hTest )
   ENDIF""", """// Debug: write test file to verify SaveConfig is called
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_debug.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "SaveConfig called at " + Time() + CRLF )
   //    FWrite( hTest, "cIniFile: " + cIni + CRLF )
   //    FClose( hTest )
   // ENDIF""")

# Remove debug verify
content = content.replace("""// Debug: verify file was written
      hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_verify.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "INI file written at " + Time() + CRLF )
         FWrite( hTest, "File: " + ::cIniFile + CRLF )
         FWrite( hTest, "Bytes written: " + Str(Len(cContent)) + CRLF )
         FClose( hTest )
      ENDIF""", """// Debug: verify file was written
      // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_verify.txt", 0 )
      // IF hTest >= 0
      //    FWrite( hTest, "INI file written at " + Time() + CRLF )
      //    FWrite( hTest, "File: " + ::cIniFile + CRLF )
      //    FWrite( hTest, "Bytes written: " + Str(Len(cContent)) + CRLF )
      //    FClose( hTest )
      // ENDIF""")

# Remove debug failed
content = content.replace("""// Debug: file creation failed
      hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_failed.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "FCreate failed at " + Time() + CRLF )
         FWrite( hTest, "File: " + ::cIniFile + CRLF )
         FClose( hTest )
      ENDIF""", """// Debug: file creation failed
      // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_saveconfig_failed.txt", 0 )
      // IF hTest >= 0
      //    FWrite( hTest, "FCreate failed at " + Time() + CRLF )
      //    FWrite( hTest, "File: " + ::cIniFile + CRLF )
      //    FClose( hTest )
      // ENDIF""")

# Remove debug from LoadConfig
content = content.replace("""// Debug: write test file to verify LoadConfig is called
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
    ENDIF""", """// Debug: write test file to verify LoadConfig is called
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
    // ENDIF""")

content = content.replace("""// Debug: file not found
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_file_not_found.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "LoadConfig: file not found at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN .F.""", """// Debug: file not found
       // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_file_not_found.txt", 0 )
       // IF hTest >= 0
       //    FWrite( hTest, "LoadConfig: file not found at " + Time() + CRLF )
       //    FClose( hTest )
       // ENDIF
       RETURN .F.""")

content = content.replace("""// Debug: empty file
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_empty.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "LoadConfig: file empty at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN .F.""", """// Debug: empty file
       // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_loadconfig_empty.txt", 0 )
       // IF hTest >= 0
       //    FWrite( hTest, "LoadConfig: file empty at " + Time() + CRLF )
       //    FClose( hTest )
       // ENDIF
       RETURN .F.""")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')