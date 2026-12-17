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
    
    # Check what's after "METHOD GetTabTitle"
    $after = $pos + 16
    Write-Host "Bytes after 'METHOD GetTabTitle':"
    for ($i = 0; $i -lt 30; $i++) {
        $b = $bytes[$after + $i]
        $c = [char]$b
        Write-Host "$($after+$i): byte=$b char='$c'"
    }
    
    # The current structure should be:
    # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) + "// Diálogo..."
    # But currently it might be: "METHOD GetTabTitle" + CRLF + "()" + CRLF
    
    # Find the "// Diálogo" comment
    $commentSearch = [System.Text.Encoding]::ASCII.GetBytes("// Diálogo")
    $commentPos = -1
    for ($i = $pos + 16; $i -le $bytes.Length - 10; $i++) {
        $match = $true
        for ($j = 0; $j -lt 10; $j++) {
            if ($bytes[$i + $j] -ne "// Diálogo"[$j]) {
                $match = $false
                break
            }
        }
        if ($match) {
            $commentPos = $i
            break
        }
    }
    
    if ($commentPos -gt 0) {
        Write-Host "Comment found at $commentPos"
        
        # The structure should be:
        # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) + "// Diálogo..."
        # Total from "METHOD GetTabTitle" to "// Diálogo" = 2 + 2 + 2 = 6 bytes
        
        $expectedCommentPos = $pos + 16 + 2 + 2 + 2  # 16 + "()" + CRLF + CRLF
        
        if ($commentPos -eq $expectedCommentPos) {
            Write-Host "Structure is correct"
        } else {
            Write-Host "Structure needs fixing. Comment at $commentPos, expected at $expectedCommentPos"
            
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..15]  # "METHOD GetTabTitle"
            $newBytes += @(40, 41)  # "()"
            $newBytes += @(13, 10)  # CRLF
            $newBytes += @(13, 10)  # CRLF
            $newBytes += $bytes[($pos + 16)..($bytes.Length - 1)]  # Rest
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed CLASS declaration"
        }
    } else {
        Write-Host "Comment not found"
    }
} else {
    Write-Host "METHOD GetTabTitle not found"
}