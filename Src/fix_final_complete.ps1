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
    Write-Host "Found METHOD GetTabTitle at position $pos"
    
    # Check what's after "METHOD GetTabTitle"
    $after = $pos + 16
    Write-Host "Bytes after 'METHOD GetTabTitle':"
    for ($i = 0; $i -lt 30; $i++) {
        $b = $bytes[$after + $i]
        $c = [char]$b
        Write-Host "$($after+$i): byte=$b char='$c'"
    }
    
    # The current structure after "METHOD GetTabTitle" is:
    # "le" (2) + CRLF (2) + CRLF (2) + CRLF (2) + CRLF (2) + "()" (2) + CRLF (2) + "// Di..."
    # We need: "METHOD GetTabTitle()" + CRLF + CRLF
    
    # Find "// Di" comment
    $commentSearch = [System.Text.Encoding]::ASCII.GetBytes("// Di")
    $commentPos = -1
    for ($i = $pos + 16; $i -le $bytes.Length - 4; $i++) {
        if ($bytes[$i] -eq 47 -and $bytes[$i + 1] -eq 47) {  # "//"
            if ($i + 3 -lt $bytes.Length -and $bytes[$i + 2] -eq 68 -and $bytes[$i + 3] -eq 105) {  # "Di"
                $commentPos = $i
                break
            }
        }
    }
    
    if ($commentPos -gt 0) {
        Write-Host "Comment found at $commentPos"
        
        # The structure should be:
        # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) = 22 bytes to comment
        $expectedCommentPos = $pos + 16 + 2 + 2 + 2
        
        if ($commentPos -gt $pos + 16) {
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..($commentPos - 1)]  # Everything before comment
            # But we need to fix the method declaration before the comment
            # Find the method declaration and fix it
            
            # Actually, let's just fix the specific corrupted line
            # Find "METHOD GetTabTit()" and fix it
            $search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTit()")
            $corruptPos = -1
            for ($i = 0; $i -le $bytes.Length - 16; $i++) {
                $match = $true
                for ($j = 0; $j -lt 16; $j++) {
                    if ($bytes[$i + $j] -ne "METHOD GetTabTit()"[$j]) {
                        $match = $false
                        break
                    }
                }
                if ($match) {
                    $corruptPos = $i
                    break
                }
            }
            
            if ($corruptPos -ge 0) {
                Write-Host "Found corrupted METHOD at $corruptPos"
                # Replace "METHOD GetTabTit()" + CRLF + "  )" + CRLF with "METHOD GetTabTitle()" + CRLF + CRLF
                $newBytes = @()
                $newBytes += $bytes[0..($corruptPos + 15)]  # "METHOD GetTabTitle"
                $newBytes += @(40, 41)  # "()"
                $newBytes += @(13, 10)  # CRLF
                $newBytes += @(13, 10)  # CRLF
                $newBytes += $bytes[($corruptPos + 16 + 2 + 4 + 2)..($bytes.Length - 1)]  # Skip corruption
                [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
                Write-Host "Fixed corrupted method name and stray )"
            } else {
                Write-Host "Corrupted METHOD not found"
            }
        } else {
            Write-Host "Comment not found"
        }
    } else {
        Write-Host "METHOD GetTabTitle not found before comment"
    }
} else {
    Write-Host "Comment not found"
}