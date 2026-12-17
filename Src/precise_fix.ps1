$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find the exact pattern: FUNCTION InputDialog(...) CRLF SPACES LOCAL
$search = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault )`r`n   LOCAL")
$replace = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault ) LOCAL")

$pos = -1
for ($i = 0; $i -le $bytes.Length - 50; $i++) {
    $match = $true
    $searchBytes = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault )`r`n   LOCAL")
    for ($j = 0; $j -lt 50; $j++) {
        if ($bytes[$i + $j] -ne $searchBytes[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        $pos = $i
        break
    }
}
# This approach won't work with variables in the search

# Let's do it manually by finding the exact byte pattern
$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Search for the pattern: FUNCTION InputDialog( cPrompt, cTitle, cDefault ) CRLF SPACES LOCAL
$searchPattern = @(70,85,78,67,84,73,79,78,32,73,110,112,117,116,68,105,97,108,40,32,99,80,114,111,109,112,116,44,32,99,84,105,116,108,101,44,32,99,68,101,102,97,117,108,116,32,41,13,10,32,32,32,32,76,79,67,65,76)
$replacePattern = @(70,85,78,67,84,73,79,78,32,73,110,112,117,116,68,105,97,108,40,32,99,80,114,111,109,112,116,44,32,99,84,105,116,108,101,44,32,99,68,101,102,97,117,108,116,32,41,32,76,79,67,65,76)

$pos = -1
for ($i = 0; $i -le $bytes.Length - 50; $i++) {
    $match = $true
    for ($j = 0; $j -lt 50; $j++) {
        if ($bytes[$i + $j] -ne $searchPattern[$j]) {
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
    $newBytes = @()
    $newBytes += $bytes[0..($pos+41)]  # Up to and including the closing paren of function declaration
    $newBytes += @(13,10)  # CRLF
    $newBytes += [System.Text.Encoding]::ASCII.GetBytes("LOCAL")  # LOCAL immediately after CRLF
    $newBytes += $bytes[($pos + 42 + 2 + 4)..($bytes.Length - 1)]  # Skip CRLF + 4 spaces, start from LOCAL
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed!"
} else {
    Write-Host "Pattern not found"
}