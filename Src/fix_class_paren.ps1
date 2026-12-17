$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix the CLASS declaration - remove the stray ")" after METHOD GetTabTitle()
$content = $content -replace "METHOD GetTabTitle\(\)\r\n  \)", "METHOD GetTabTitle()"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII