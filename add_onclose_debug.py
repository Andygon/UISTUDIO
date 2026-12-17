with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "OnClose called at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF
   
   FOR i := 1 TO Len( ::aOpenEditors )"""

new = """// LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   // IF hTest >= 0
   //    FWrite( hTest, "OnClose called at " + Time() + CRLF )
   //    FClose( hTest )
   // ENDIF
   
   // Debug: OnClose called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnClose called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   FOR i := 1 TO Len( ::aOpenEditors )"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')