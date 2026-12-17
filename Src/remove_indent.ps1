$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find: FUNCTION InputDialog( cPrompt, cTitle, cDefault ) CRLF SPACE SPACE SPACE SPACE LOCAL
# Replace with: FUNCTION InputDialog( cPrompt, cTitle, cDefault ) CRLF LOCAL

# Search for the exact byte pattern around the function declaration
$funcDecl = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault )")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 42; $i++) {
    $match = $true
    for ($j = 0; $j -lt 42; $j++) {
        if ($bytes[$i + $j] -ne $funcDecl[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        $pos = $i
        break
    }
}

if ($pos -ge 0) {
    # Find CRLF after function declaration
    $afterDecl = $pos + 42  # Length of "FUNCTION InputDialog( cPrompt, cTitle, cDefault )"
    if ($bytes[$pos + 42] -eq 13 -and $bytes[$pos + 43] -eq 10) {
        $crlfEnd = $pos + 44  # After CRLF
    } else {
        Write-Host "CRLF not found after function declaration"
        exit
    }
    
    # Count spaces after CRLF
    $spaceCount = 0
    $idx = $pos + 44
    while ($idx -lt $bytes.Length -and ($bytes[$idx] -eq 32 -or $bytes[$idx] -eq 9)) {
        $idx++
    }
    $spaceCount = $idx - ($pos + 44)
    
    Write-Host "Found $spaceCount spaces after CRLF"
    
    if ($spaceCount -gt 0) {
        # Remove the spaces
        $newBytes = @()
        $newBytes += $bytes[0..($pos + 43)]  # Up to and including CRLF
        $newBytes += $bytes[($pos + 44 + $spaceCount)..($bytes.Length - 1)]  # Skip spaces, start from first non-space
        
        [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
        Write-Host "Removed $spaceCount spaces before first LOCAL"
    } else {
        Write-Host "No spaces found to remove"
    }
} else {
    Write-Host "Function declaration not found"
}