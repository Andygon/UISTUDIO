# Reemplazar RunShell con hb_Run en MainWindow.prg
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Reemplazar RunShell con hb_Run
content = content.replace('RunShell( "', 'hb_Run( "' )

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('MainWindow.prg actualizado')