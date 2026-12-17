$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# 1. Fix the CLASS declaration: "METHOD GetTabTitle()" + CRLF + CRLF before "// Di"
# Find "// Di" comment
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
        
        # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
        $newBytes = @()
        $newBytes += $bytes[0..($commentPos - 1)]  # Everything before comment
        
        # But we need to fix the method declaration before the comment
        # Find the method declaration position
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
            # The structure should be:
            # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) = 22 bytes to comment
            # But currently there's corruption
            
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..($commentPos - 1)]  # Everything before comment
            
            # But we need to fix the method declaration before the comment
            # The method declaration is at $methodPos
            # It should be "METHOD GetTabTitle()" + CRLF + CRLF before comment
            
            # Actually, let's just rebuild the CLASS declaration section
            # Find the start of the CLASS declaration section
            
            # For now, let's just fix the specific corrupted lines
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
                
                # The corrupted section is:
                # "METHOD GetTabTit()" (16) + CRLF (2) + "  )" (4) + CRLF (2) = 24 bytes
                # Should be: "METHOD GetTabTitle()" (18) + CRLF (2) + CRLF (2) = 22 bytes
                
                $corruptEnd = $corruptPos + 16 + 2 + 4 + 2  # 24 bytes
                
                $newBytes = @()
                $newBytes += $bytes[0..($corruptPos + 15)]  # "METHOD GetTabTitle"
                $newBytes += @(40, 41)  # "()"
                $newBytes += @(13, 10)  # CRLF
                $newBytes += @(13, 10)  # CRLF
                $newBytes += $bytes[($corruptPos + 24)..($bytes.Length - 1)]  # Skip corruption
                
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