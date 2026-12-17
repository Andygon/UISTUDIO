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
    
    # Show bytes around comment
    for ($i = -10; $i -lt 20; $i++) {
        $b = $bytes[$commentPos + $i]
        $c = [char]$b
        Write-Host "$($commentPos+$i): byte=$b char='$c'"
    }
    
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
        
        # Show bytes between method and comment
        Write-Host "Bytes between method and comment:"
        for ($i = $methodPos + 16; $i -lt $commentPos; $i++) {
            $b = $bytes[$i]
            $c = [char]$b
            Write-Host "$i: byte=$b char='$c'"
        }
        
        # The structure should be:
        # "METHOD GetTabTitle" (16) + "()" (2) + CRLF (2) + CRLF (2) = 22 bytes to comment
        $expectedCommentPos = $methodPos + 16 + 2 + 2 + 2
        
        if ($commentPos -gt $methodPos + 16) {
            # Fix: Ensure "METHOD GetTabTitle()" + CRLF + CRLF before comment
            $newBytes = @()
            $newBytes += $bytes[0..($methodPos + 15)]  # "METHOD GetTabTitle"
            $newBytes += @(40, 41)  # "()"
            $newBytes += @(13, 10)  # CRLF
            $newBytes += @(13, 10)  # CRLF
            $newBytes += $bytes[($methodPos + 16)..($bytes.Length - 1)]  # Rest
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed CLASS declaration"
        } else {
            Write-Host "Comment not found after METHOD GetTabTitle"
        }
    } else {
        Write-Host "METHOD GetTabTitle not found before comment"
    }
} else {
    Write-Host "Comment not found"
}