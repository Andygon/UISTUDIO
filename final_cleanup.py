with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove remaining ConnectEvents debug comments
content = content.replace("""// FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bValid: called before close, return .T. to allow or .F. to cancel
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   ::bValid := {|oSelf| ::OnClose() }
   ::bGotFocus := {|| ::OnActivate() }
   ::bLostFocus := {|| ::OnLostFocus() }
RETURN NIL""", """// FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bValid: called before close, return .T. to allow or .F. to cancel
   // bGotFocus: no params - window activation
   // bLostFocus: no params - window deactivation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   ::bValid := {|oSelf| ::OnClose() }
   ::bGotFocus := {|| ::OnActivate() }
   ::bLostFocus := {|| ::OnLostFocus() }
RETURN NIL""")

# Remove lInOnLostFocus DATA member comment
content = content.replace("""   DATA lInOnLostFocus   // Flag para evitar recursión en OnLostFocus (ya no se usa, se mantiene por compatibilidad)

   //----------------------------------------------------------------------------//
   // Constructor""", """   //----------------------------------------------------------------------------//
   // Constructor""")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('MainWindow Done')

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove remaining test files from uistudio.prg
content = content.replace("""// Debug: before CheckDependencies
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""", "")

content = content.replace("""hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_checkdeps.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", "")

content = content.replace("""// Debug: before window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""", "")

content = content.replace("""// Debug: after window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""", "")

content = content.replace("""// Debug: before GetAppState
// hTest3 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_getappstate.txt", 0 )
// IF hTest3 >= 0
//    FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
//    FClose( hTest3 )
// ENDIF""", "")

content = content.replace("""// Debug: after LoadConfig
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_loadconfig.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""", "")

content = content.replace("""// Debug: before CheckDependencies
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""", "")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')