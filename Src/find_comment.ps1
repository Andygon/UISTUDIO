$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find all "//" sequences
for ($i = 0; $i -le $bytes.Length - 2; $i++) {
    if ($bytes[$i] -eq 47 -and $bytes[$i + 1] -eq 47) {  # "//"
        Write-Host "Found // at $i"
        # Show next 10 chars
        for ($j = 0; $j -lt 10; $j++) {
            $b = $bytes[$i + 2 + $j]
            $c = [char]$b
            Write-Host "  $($i+2+$j): byte=$b char='$c'"
        }
        Write-Host "---"
    }
}