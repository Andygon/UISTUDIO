with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   LOCAL hTest
   
   // Debug: write test file to verify Initialize is called
   // hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_initialize.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "Initialize called at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF"""

new = """METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   LOCAL hTest
   
   // Debug: write test file to verify Initialize is called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_initialize.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Initialize called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')