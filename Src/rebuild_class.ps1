$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix the corrupted METHOD GetTabTitle line
$content = $content -replace "METHOD GetTabTitle\r\n  it\r\n  ult \)\r\n", "METHOD GetTabTitle()\r\n"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII