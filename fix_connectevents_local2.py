with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::bQueryClose := {|oSelf| 
       LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN ::OnClose() 
    }"""

new = """::bQueryClose := {|oSelf| 
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       RETURN ::OnClose() 
    }"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')