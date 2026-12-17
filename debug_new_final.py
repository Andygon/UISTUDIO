with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """METHOD New() CLASS UIStudioMainWindow
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
   ::nConfigTimerID := 0
   
   // Debug: before Super:New
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_before_super.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before Super:New at " + Time() + CRLF )
      FClose( hTest )
   ENDIF"""

new = """METHOD New() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
   ::nConfigTimerID := 0
   
   // Debug: before Super:New
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_before_super.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before Super:New at " + Time() + CRLF )
      FClose( hTest )
   ENDIF"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')