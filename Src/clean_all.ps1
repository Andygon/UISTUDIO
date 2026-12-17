$files = @(
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\BuildEngine.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\Project.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\ProjectLoader.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorTabs.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\ProjectTree.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\OutputPanel.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\Config.prg',
    'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\HarbourCompatImpl.prg'
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "Cleaning $file..."
        $content = Get-Content $file -Raw
        $lines = $content -split "`r`n"
        $newLines = @()
        
        foreach ($line in $lines) {
            $trimmed = $line.Trim()
            
            # Skip lines containing diagnostic patterns
            if ($line -match 'test_.*\.txt') { continue }
            if ($line -match 'FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_') { continue }
            if ($line -match 'FWrite\( hTest') { continue }
            if ($line -match 'FClose\( hTest \)') { continue }
            if ($line -match 'hTest := FCreate') { continue }
            if ($line -match 'hTest := ') { continue }
            if ($line -match 'LOCAL hTest') { continue }
            if ($trimmed -match '^// Debug') { continue }
            if ($trimmed -match '^// Debug:') { continue }
            if ($line -match 'test_.*\.txt') { continue }
            if ($line -match 'hTest :=') { continue }
            if ($line -match 'hTest =') { continue }
            if ($line -match 'FWrite\( hTest') { continue }
            if ($line -match 'FClose\( hTest') { continue }
            if ($trimmed -eq 'IF hTest >= 0') { continue }
            if ($line -match 'hTest >=') { continue }
            if ($trimmed -eq 'ENDIF' -and ($newLines[-1] -match 'IF hTest >= 0')) { continue }
            
            $newLines += $line
        }
        
        $newContent = $newLines -join "`r`n"
        $newContent | Set-Content $file
        Write-Host "Cleaned $file"
    }
}