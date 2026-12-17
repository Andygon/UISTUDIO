$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove METHOD InputDialog from CLASS declaration
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r?\n', ''

# Remove duplicate FUNCTION InputDialog - keep only first occurrence
$count = 0
$content = [regex]::Replace($content, 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)', {
    param($match)
    $script:count++
    if ($script:count -eq 1) {
        return $match.Value
    } else {
        return ""
    }
})

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline