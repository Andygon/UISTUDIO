$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Find the InputDialog function
$pos = $content.IndexOf("FUNCTION InputDialog( cPrompt, cTitle, cDefault )")
if ($pos -ge 0) {
    # Show 200 chars after the function declaration
    $substring = $content.Substring($pos, 300)
    Write-Host "Found at position $pos"
    Write-Host "Bytes:" 
    for ($i = 0; $i -lt 200; $i++) {
        $char = $content[$pos + $i]
        $byte = [int][char]$char
        Write-Host "$($pos+$i): char='$char' byte=$byte"
    }
}