$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$pos = $content.IndexOf("FUNCTION InputDialog( cPrompt, cTitle, cDefault )")
if ($pos -ge 0) {
    for ($i = 0; $i -lt 150; $i++) {
        $char = $content[$pos + $i]
        $byte = [int][char]$char
        Write-Host "$($pos+$i): char='$([char]$content[$pos+$i])' byte=$byte"
    }
}