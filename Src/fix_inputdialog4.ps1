$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove METHOD InputDialog from CLASS declaration
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r?\n', ''

# Remove all FUNCTION InputDialog except the first one
$first = $true
$content = [regex]::Replace($content, 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)', {
    param($match)
    global $first
    if ($first) {
        $first = $false
        return $match.Value
    } else {
        return ""
    }
})

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline