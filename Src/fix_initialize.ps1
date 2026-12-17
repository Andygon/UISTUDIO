$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Fix Initialize method - add missing ENDIFs
$old = @"
METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   
   
   // 1. El menú ya está definido via preprocesador y asociado a la ventana
   // No necesitamos BuildMainMenu()
   
   // 2. Crear toolbar
   IF !::CreateToolBar()
      lSuccess := .F.
   
   // ENDIF
   
   // 3. Crear statusbar
   IF !::CreateStatusBar()
      lSuccess := .F.
   
   // ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   
   // ENDIF
   
   // Conectar eventos
   ::ConnectEvents()
   
   ::lLayoutReady := .T.
   
   // Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
RETURN lSuccess
"@

$new = @"
METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   
   
   // 1. El menú ya está definido via preprocesador y asociado a la ventana
   // No necesitamos BuildMainMenu()
   
   // 2. Crear toolbar
   IF !::CreateToolBar()
      lSuccess := .F.
   ENDIF
   
   // 3. Crear statusbar
   IF !::CreateStatusBar()
      lSuccess := .F.
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()
   
   ::lLayoutReady := .T.
   
   // Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
RETURN lSuccess
"@

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new
$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'