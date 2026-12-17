with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    lines = f.readlines()

# Find the line with "DATA nConfigTimerID"
for i, line in enumerate(lines):
    if 'DATA nConfigTimerID' in line:
        # Insert after this line
        lines.insert(i + 1, '   DATA lInOnLostFocus   // Flag para evitar recursión en OnLostFocus\n')
        print(f'Inserted at line {i+2}')
        break

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.writelines(lines)

print('Done')