$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "// Di" (start of comment, ignoring corrupted ó)
$commentPos = -1
for ($i = 0; $i -le $bytes.Length - 4; $i++) {
    if ($bytes[$i] -eq 47 -and $bytes[$i + 1] -eq 47) {  # "//"
        if ($i + 3 -lt $bytes.Length -and $bytes[$i + 2] -eq 68 -and $bytes[$i + 3] -eq 105) {  # "Di"
            $commentPos = $i
            break
        }
    }
}

if ($commentPos -gt 0) {
    Write-Host "Comment found at $commentPos"
    
    # Find "METHOD GetTabTitle" before this comment
    $methodSearch = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
    $methodPos = -1
    for ($i = 0; $i -le $commentPos - 16; $i++) {
        $match = $true
        for ($j = 0; $j -lt 16; $j++) {
            if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
                $match = $false
                break
            }
        }
        if ($match) {
            $methodPos = $i
            break
        }
    }
    
    if ($methodPos -ge 0) {
        Write-Host "METHOD GetTabTitle found at $methodPos"
        
        # The structure should be:
        # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) = 22 bytes to comment
        $expectedCommentPos = $methodPos + 16 + 2 + 2 + 2
        
        if ($commentPos -gt $methodPos + 16) {
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..($commentPos - 1)]  # Everything before comment
            # But we need to fix the method declaration before the comment
            # Find the method position and fix it
            
            # Find the exact position of "METHOD GetTabTitle" (without parentheses)
            $methodSearch = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
            $methodPos = -1
            for ($i = 0; $i -le $bytes.Length - 16; $i++) {
                $match = $true
                for ($j = 0; $j -lt 16; $j++) {
                    if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
                        $match = $false
                        break
                    }
                }
                if ($match) {
                    $methodPos = $i
                    break
                }
            }
            
            if ($methodPos -ge 0) {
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
                Write-Host "METHOD GetTabTitle not found before comment"
            }
        } else {
            Write-Host "Comment not found"
        }
    } else {
        Write-Host "Comment not found"
    }
}