FUNCTION Main()
   LOCAL cIni := "C:\Users\Andres\AppData\Roaming\UIStudio\uistudio.ini"
   LOCAL cContent := "[Test]" + Chr(13)+Chr(10) + "Test=1" + Chr(13)+Chr(10)
   LOCAL hFile := FCreate( cIni, 0 )
   
   IF hFile >= 0
      ? "FCreate succeeded"
      FWrite( 0, "test", 4 )  // Test FWrite
      FClose( hFile )
      ? "FClose done"
   ELSE
      ? "FCreate failed"
   ENDIF
   
   // Test with proper FWrite
   hFile := FCreate( cIni, 0 )
   IF hFile >= 0
      FWrite( hFile, "test", 4 )
      FClose( hFile )
      ? "Write test done"
   ENDIF
   
   IF File( cIni )
      ? "File exists: " + cIni
   ELSE
      ? "File NOT created"
   ENDIF
   
   WAIT
RETURN 0