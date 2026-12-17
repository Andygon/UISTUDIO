$lines = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'
for ($i = 1045; $i -le 1065; $i++) {
    Write-Host "$i: $($lines[$i-1])"
}