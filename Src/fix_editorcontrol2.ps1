$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'
$new = @()
for ($i = 0; $i -lt $content.Count; $i++) {
    $lineNum = $i + 1
    # Skip lines 1030-1048 (the duplicate InputDialog implementation)
    if ($lineNum -ge 1030 -and $lineNum -le 1048) {
        continue
    }
    $new += $content[$i]
}
$new | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'