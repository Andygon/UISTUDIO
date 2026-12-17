FUNCTION Main()
   LOCAL hFile := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_write.txt", 0 )
   IF hFile >= 0
      FWrite( hFile, "Test write at " + Time() + CRLF )
      FClose( hFile )
      ? "File written successfully"
   ELSE
      ? "Failed to create file"
   ENDIF
   WAIT
RETURN 0