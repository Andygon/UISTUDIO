with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    lines = f.readlines()

# Find the Initialize method end and remove timer code
# Look for the pattern around line 899-926
new_lines = []
i = 0
while i < len(lines):
    line = lines[i]
    # Check if we're at the timer creation section in Initialize
    if '// Timer para guardar configuración periódicamente (cada 10 segundos)' in line:
        # Skip until RETURN lSuccess
        while i < len(lines) and 'RETURN lSuccess' not in lines[i]:
            i += 1
        # Add the RETURN line
        if i < len(lines):
            new_lines.append(lines[i])
            i += 1
        continue
    new_lines.append(line)
    i += 1

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.writelines(new_lines)

print('Done')