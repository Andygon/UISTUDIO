$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle" (without parentheses)
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 16; $i++) {
    $match = $true
    for ($j = 0; $j -lt 16; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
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
    Write-Host "Found at position $pos"
    
    # The current structure at $pos is:
    # "METHOD GetTabTitle" (16 bytes)
    # Then there are multiple CRLF and "()" sequences
    # We need to find the "// Diálogo" comment
    
    # Find "// Diálogo" comment
    $commentSearch = [System.Text.Encoding]::ASCII.GetBytes("// Di")
    $commentPos = -1
    for ($i = $pos + 16; $i -le $bytes.Length - 2; $i++) {
        if ($bytes[$i] -eq 47 -and $bytes[$i + 1] -eq 47) {  # "//"
            # Check if next chars are "Di"
            if ($i + 3 -lt $bytes.Length -and $bytes[$i + 2] -eq 68 -and $bytes[$i + 3] -eq 105) {  # "Di"
                $commentPos = $i
                break
            }
        }
    }
    
    if ($commentPos -gt 0) {
        Write-Host "Comment found at $commentPos"
        
        # The structure should be:
        # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) + "// Diálogo..."
        # Total from "METHOD GetTabTitle" to "//" = 2 + 2 + 2 = 6 bytes
        
        $expectedCommentPos = $pos + 16 + 2 + 2 + 2  # 16 + "()" + CRLF + CRLF = 22
        
        if ($commentPos -gt $pos + 16) {
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
            $newBytes += @(40, 41)  # "()"
            $newBytes += @(13, 10)  # CRLF
            $newBytes += @(13, 10)  # CRLF
            $newBytes += $bytes[($pos + 16)..($bytes.Length - 1)]  # Rest
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed CLASS declaration"
        } else {
            Write-Host "Comment not found after METHOD GetTabTitle"
        }
    } else {
        Write-Host "Comment not found"
    }
} else {
    Write-Host "METHOD GetTabTitle not found"
}