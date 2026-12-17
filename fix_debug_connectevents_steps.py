with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   ::bQueryClose := {|oSelf| 
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN ::OnClose() 
    }
   ::bLostFocus := {|| ::OnLostFocus() }
   ::bGotFocus := {|| ::OnActivate() }"""

new = """::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   
   // Debug after bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bQueryClose := {|oSelf| 
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN ::OnClose() 
    }
   
   // Debug after bQueryClose
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bqueryclose.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bQueryClose at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bLostFocus := {|| ::OnLostFocus() }
   
   // Debug after bLostFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_blostfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bLostFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bGotFocus := {|| ::OnActivate() }"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')