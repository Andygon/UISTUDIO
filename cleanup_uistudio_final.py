with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove debug statements
content = content.replace("""// Debug: before GetAppState
hTest3 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_getappstate.txt", 0 )
IF hTest3 >= 0
   FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
   FClose( hTest3 )
ENDIF""", """// Debug: before GetAppState
// hTest3 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_getappstate.txt", 0 )
// IF hTest3 >= 0
//    FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
//    FClose( hTest3 )
// ENDIF""")

content = content.replace("""// Debug: after LoadConfig
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_loadconfig.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", """// Debug: after LoadConfig
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_loadconfig.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace("""// Debug: before CheckDependencies
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", """// Debug: before CheckDependencies
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace("""hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_checkdeps.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", """// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_checkdeps.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace("""// Debug: before window creation
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_new.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "Before New() at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", """// Debug: before window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_before_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "Before New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

content = content.replace("""// Debug: after window creation
hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_new.txt", 0 )
IF hTest2 >= 0
   FWrite( hTest2, "After New() at " + Time() + CRLF )
   FClose( hTest2 )
ENDIF""", """// Debug: after window creation
// hTest2 := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_new.txt", 0 )
// IF hTest2 >= 0
//    FWrite( hTest2, "After New() at " + Time() + CRLF )
//    FClose( hTest2 )
// ENDIF""")

# Remove GetAppState debug
content = content.replace("""FUNCTION GetAppState()
   STATIC oInstance
   
   // Debug: write test file to verify GetAppState is called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_getappstate.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "GetAppState called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   IF oInstance == NIL
      oInstance := CUIAppState():New()
   ENDIF
RETURN oInstance""", """FUNCTION GetAppState()
   STATIC oInstance
   
   IF oInstance == NIL
      oInstance := CUIAppState():New()
   ENDIF
RETURN oInstance""")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')