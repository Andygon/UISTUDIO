with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   
   // Debug after bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF"""

new = """// Debug before bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   
   // Debug after bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')