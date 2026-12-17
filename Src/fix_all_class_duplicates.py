import re

content = open('Project.prg', 'r', encoding='latin-1').read()

# Find the CLASS block
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', content.find('CLASS Project'))
class_block = content[class_start:endclass_pos]

# Remove ALL duplicate METHOD declarations in CLASS block
# Keep only the first occurrence of each method
lines = class_block.split('\n')
new_lines = []
seen_methods = set()

for line in lines:
    # Check if this line declares a METHOD
    method_match = re.match(r'^\s*METHOD\s+(\w+)', line)
    if method_match:
        method_name = method_match.group(1).lower()
        if method_name not in seen_methods:
            seen_methods.add(method_name)
            new_lines.append(line)
        # else: skip duplicate
    else:
        new_lines.append(line)

new_class_block = '\n'.join(new_lines)

# Replace the CLASS block
new_content = content[:class_start] + new_class_block + content[endclass_pos + len("ENDCLASS"):]

open('Project.prg', 'w', encoding='latin-1').write(new_content)
print("Fixed CLASS declaration - removed ALL duplicates!")