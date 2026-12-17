with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::oConfigTimer := TTimer():New( 10000, {|| GetAppState():SaveConfig() }, Self )
    IF ::oConfigTimer != NIL
       ::oConfigTimer:Activate()"""

new = """::oConfigTimer := TTimer():New( 10000, {|| GetAppState():SaveConfig() }, Self )
   
   // Debug after New
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_after_new.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After New, oConfigTimer=" + If(::oConfigTimer != NIL, "OK", "NIL") + CRLF )
      FClose( hTest )
   ENDIF
   
   IF ::oConfigTimer != NIL
       ::oConfigTimer:Activate()"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')