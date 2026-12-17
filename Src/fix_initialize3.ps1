$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Replace the specific pattern in Initialize method
$content = $content -replace '// ENDIF\s*`r`n\s*// 3\. Crear statusbar', "ENDIF`r`n`r`n   // 3. Crear statusbar"
$content = $content -replace '// ENDIF\s*`r`n\s*// 3\. Crear layout principal', "ENDIF`r`n`r`n   // 3. Crear layout principal"

$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'