content = open('EditorTabs.prg', 'r', encoding='latin-1').read()

# Find the exact position
idx = content.find('METHOD OnTabClick()')
print("Found at:", idx)
print("Context:", repr(content[idx:idx+150]))

# The issue is the indentation - let's do a more targeted fix
lines = content.split('\n')
for i, line in enumerate(lines):
    if 'METHOD OnTabClick()' in line:
        print(f"Line {i+1}: {repr(line)}")
    if '// Resize' in line and i > 30:
        print(f"Line {i+1}: {repr(line)}")
    if 'METHOD OnSize' in line and i > 30:
        print(f"Line {i+1}: {repr(line)}")

# Insert SwitchToTab after OnTabClick
new_lines = []
for i, line in enumerate(lines):
    new_lines.append(line)
    if 'METHOD OnTabClick()' in line and i < len(lines) - 1 and '// Resize' in lines[i+2]:
        # Insert after the blank line following OnTabClick
        new_lines.append('    ')
        new_lines.append('    // Navegación de tabs')
        new_lines.append('    METHOD SwitchToTab( nIndex )')
        new_lines.append('    ')

new_content = '\n'.join(new_lines)
open('EditorTabs.prg', 'w', encoding='latin-1').write(new_content)
print("Fixed EditorTabs CLASS declaration!")