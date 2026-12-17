$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'
$new = @()
$skip = $false
for ($i = 0; $i -lt $content.Count; $i++) {
    $line = $content[$i]
    if ($line -match '^ //---.*Di.*logo personalizado') {
        $skip = $true
        continue
    }
    if ($skip -and $line -match '^ RETURN ""$') {
        $skip = $false
        continue
    }
    if (-not $skip) {
        $new += $line
    }
}
$new | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'