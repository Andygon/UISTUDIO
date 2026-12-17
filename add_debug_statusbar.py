with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// 3. Crear statusbar
    IF !::CreateStatusBar()
       lSuccess := .F.
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()"""

new = """// 3. Crear statusbar
    IF !::CreateStatusBar()
       lSuccess := .F.
   ENDIF
   
   // Debug after CreateStatusBar
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_statusbar.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateStatusBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   ENDIF
   
   // Debug after CreateLayout
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_layout.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateLayout at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')