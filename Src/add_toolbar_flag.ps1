$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$old = "   DATA aCmdLineArgs      // Argumentos de lí" + "nea de comandos pendientes`r`n   //----------------------------------------------------------------------------//"
$new = "   DATA aCmdLineArgs      // Argumentos de línea de comandos pendientes`r`n   DATA lToolBarBgSet     // .T. cuando fondo de toolbar ya establecido`r`n   //----------------------------------------------------------------------------//"
$content = $content -replace [regex]::Escape($old), $new
$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'