with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::bLostFocus := {|| ::OnLostFocus() }
   ::bGotFocus := {|| ::OnActivate() }
RETURN NIL

//----------------------------------------------------------------------------//
"""

new = """::bLostFocus := {|| ::OnLostFocus() }
   ::bGotFocus := {|| ::OnActivate() }
   
   // Debug: ConnectEvents completed
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')