import re

content = open('Project.prg', 'r', encoding='latin-1').read()

# Find the CLASS block
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', content.find('CLASS Project'))

# The CLASS block has duplicate GetCompiler (in "Proyecto" section and "Paths" section)
# Let me remove the duplicate in "Paths" section

# Find the "Paths" section duplicate GetCompiler
# The pattern is: "METHOD GetCompiler()" appears twice
# First occurrence is in "Proyecto" section, second in "Paths" section

class_block = content[class_start:endclass_pos]

# Remove the duplicate GetCompiler in Paths section (the second occurrence)
# Keep only the first occurrence
lines = class_block.split('\n')
new_lines = []
seen_getcompiler = False

for line in lines:
    if 'METHOD GetCompiler()' in line:
        if not seen_getcompiler:
            seen_getcompiler = True
            new_lines.append(line)
        # else skip the duplicate
    else:
        new_lines.append(line)

new_class_block = '\n'.join(new_lines)

# Replace the CLASS block
new_content = content[:class_start] + new_class_block + content[endclass_pos + len("ENDCLASS"):]

open('Project.prg', 'w', encoding='latin-1').write(new_content)
print("Fixed CLASS declaration - removed duplicate GetCompiler!")