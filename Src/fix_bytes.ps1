$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find the duplicate line: "METHOD GetTabTitle()`r`n      METHOD InputDialog( cPrompt, cTitle, cDefault )`r`n"
# The pattern is: "METHOD GetTabTitle()" followed by CRLF, 6 spaces, "METHOD InputDialog( cPrompt, cTitle, cDefault )", CRLF
# Replace with just "METHOD GetTabTitle()" followed by CRLF

$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()")
$search2 = [System.Text.Encoding]::ASCII.GetBytes("      METHOD InputDialog( cPrompt, cTitle, cDefault )")

# Find the first occurrence of "METHOD GetTabTitle()"
$pos = -1
for ($i = 0; $i -le $bytes.Length - 20; $i++) {
    $match = $true
    for ($j = 0; $j -lt 18; $j++) {
        if ($bytes[$i + $j] -ne [byte][char]"METHOD GetTabTitle()"[$j]) {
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
    # Check if the next line is the duplicate
    $afterPos = $pos + 18  # Length of "METHOD GetTabTitle()"
    if ($bytes[$pos + 18] -eq 13 -and $bytes[$pos + 19] -eq 10) {
        # Found CRLF after METHOD GetTabTitle()
        # Check if next is 6 spaces + METHOD InputDialog
        $checkPos = $pos + 20
        $match2 = $true
        $checkBytes = [System.Text.Encoding]::ASCII.GetBytes("      METHOD InputDialog( cPrompt, cTitle, cDefault )")
        for ($j = 0; $j -lt $checkBytes.Length; $j++) {
            if ($bytes[$checkPos + $j] -ne $checkBytes[$j]) {
                $match2 = $false
                break
            }
        }
        if ($match2) {
            # Found duplicate! Remove it.
            $duplicateEnd = $checkPos + $checkBytes.Length
            if ($bytes[$duplicateEnd] -eq 13 -and $bytes[$duplicateEnd + 1] -eq 10) {
                $duplicateEnd += 2  # Include CRLF
            }
            
            # Remove the duplicate line
            $newBytes = @()
            $newBytes += $bytes[0..($pos + 19)]  # Up to and including CRLF after METHOD GetTabTitle()
            $newBytes += $bytes[$duplicateEnd..($bytes.Length - 1)]
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed duplicate METHOD InputDialog"
        } else {
            Write-Host "Duplicate line not found after METHOD GetTabTitle()"
        }
    } else {
        Write-Host "CRLF not found after METHOD GetTabTitle()"
    }
} else {
    Write-Host "METHOD GetTabTitle() not found"
}