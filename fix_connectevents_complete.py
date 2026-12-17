with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Find and replace the entire ConnectEvents method
old_method = """METHOD ConnectEvents() CLASS UIStudioMainWindow
   // Debug: ConnectEvents called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents started at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bQueryClose: called before close, return .T. to allow or .F. to cancel
   // bLostFocus: no params - window deactivation (save config here as fallback)
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   ::bQueryClose := {|oSelf| 
       LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN ::OnClose() 
    }
   ::bLostFocus := {|| ::OnLostFocus() }
   ::bGotFocus := {|| ::OnActivate() }
   
   // Debug: ConnectEvents completed
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
RETURN NIL"""

new_method = """METHOD ConnectEvents() CLASS UIStudioMainWindow
   LOCAL hTest
   
   // Debug: ConnectEvents called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents started at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug before bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bQueryClose: called before close, return .T. to allow or .F. to cancel
   // bLostFocus: no params - window deactivation (save config here as fallback)
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   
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
   
   ::bGotFocus := {|| ::OnActivate() }
   
   // Debug after bGotFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bgotfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bGotFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug: ConnectEvents completed
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
RETURN NIL"""

content = content.replace(old_method, new_method)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')