$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$classStart = $content.IndexOf('CLASS EditorControl FROM TControl')
$endClass = $content.IndexOf('ENDCLASS', $classStart)
$classBlock = $content.Substring($classStart, $endClass - $classStart)
$declared = [System.Text.RegularExpressions.Regex]::Matches($classBlock, '^\s*METHOD\s+(\w+)', [System.Text.RegularExpressions.RegexOptions]::Multiline)
$impl = [System.Text.RegularExpressions.Regex]::Matches($content, 'METHOD\s+(\w+)\s*\(.*?\)\s*CLASS\s+EditorControl', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
$declaredSet = @{}
foreach ($m in $declared) { $declaredSet[$m.Groups[1].Value.ToLower()] = $true }
$implSet = @{}
foreach ($m in $impl) { $implSet[$m.Groups[1].Value.ToLower()] = $true }
$missing = $implSet.Keys | Where-Object { $declaredSet.ContainsKey($_) -eq $false }
$extra = $declaredSet.Keys | Where-Object { $implSet.ContainsKey($_) -eq $false }
Write-Host 'Missing from CLASS declaration:'
$missing | Sort-Object | ForEach-Object { Write-Host "  $_" }
Write-Host "Extra in CLASS declaration (not implemented):"
$extra | Sort-Object | ForEach-Object { Write-Host "  $_" }
Write-Host "Total declared: $($declaredSet.Count)"
Write-Host "Total implemented: $($implSet.Count)"