cd "C:\PRG\XDCODE\PRJ\UISTUDIO\Docs"
Get-ChildItem *.txt | ForEach-Object {
    $dest = "..\Md\" + $_.BaseName + ".md"
    Copy-Item $_.FullName $dest
    Write-Host "Copied: $($_.Name) -> $dest"
}