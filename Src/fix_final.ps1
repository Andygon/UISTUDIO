$lines = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Encoding ASCII

# Fix lines 113-120 (0-indexed: 112-119)
# Line 113: "    // Tab title"
# Line 114: "    METHOD GetTabTit()"
# Line 115: ""
# Line 116: ""
# Line 118: "()"
# Line 119: "    // Diálogo personalizado para entrada de texto"
# Line 120: "ENDCLASS"

# Fix line 114: "METHOD GetTabTit()" -> "METHOD GetTabTitle()"
$lines[113] = "    METHOD GetTabTitle()"

# Remove empty lines 115, 116, 117 (indices 114, 115, 116)
# Remove line 118: "()"
# Keep line 119 (comment) and 120 (ENDCLASS)

# Remove lines 115, 116, 117 (indices 114, 115, 116) - three empty lines
# Remove line 118 (index 117): "()"

# The lines array is 0-indexed, so:
# Line 114 = index 113
# Line 115 = index 114
# Line 116 = index 115
# Line 117 = index 116
# Line 118 = index 117
# Line 119 = index 118
# Line 120 = index 119

# Remove indices 114, 115, 116 (three empty lines)
# Remove index 117 (the "()")

$newLines = @()
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($i -eq 113) {  # Line 114: "METHOD GetTabTit()"
        $lines[$i] = "    METHOD GetTabTitle()"
    } elseif ($i -ge 114 -and $i -le 117) {  # Remove indices 114, 115, 116, 117 (empty lines and "()")
        continue
    } else {
        $newLines += $lines[$i]
    }
}

# Actually, let's just rebuild the specific section
# Lines 0-113 (0-112) stay the same
# Line 113 (index 113): "    METHOD GetTabTitle()"
# Then blank line
# Then comment line
# Then ENDCLASS

$newLines = $lines[0..112]  # Up to "    // Tab title"
$newLines += "    METHOD GetTabTitle()"
$newLines += ""  # blank line
$newLines += $lines[118]  # "    // Diálogo personalizado para entrada de texto"
$newLines += $lines[119]  # "ENDCLASS"
$newLines += $lines[120..($lines.Count - 1)]  # Rest of file

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value ($newLines -join "`r`n") -Encoding ASCII