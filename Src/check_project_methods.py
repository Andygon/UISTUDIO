import re

with open('Project.prg', 'r', encoding='latin-1') as f:
    content = f.read()

# Find ENDCLASS position
endclass_pos = content.find('ENDCLASS')
class_block = content[:endclass_pos]

# Find all METHOD declarations in CLASS block
class_methods = re.findall(r'^\s*METHOD\s+(\w+)', class_block, re.MULTILINE | re.IGNORECASE)
print('Methods declared in CLASS block:')
for m in class_methods:
    print(f'  {m}')
print(f'Total declared in CLASS: {len(class_methods)}')

# Find all METHOD implementations (METHOD xxx CLASS Project)
impl_methods = re.findall(r'METHOD\s+(\w+)\s*\(.*?\)\s*CLASS\s+Project', content, re.IGNORECASE)
print('\nMethods implemented:')
for m in impl_methods:
    print(f'  {m}')
print(f'Total implemented: {len(impl_methods)}')

# Find methods implemented but not declared
declared_set = set(m.lower() for m in class_methods)
implemented_set = set(m.lower() for m in impl_methods)

missing = implemented_set - declared_set
extra = declared_set - implemented_set

print(f'\nMissing from CLASS declaration: {missing}')
print(f'Extra in CLASS declaration (not implemented): {extra}')

# Check for duplicates in implementations
from collections import Counter
impl_counter = Counter(m.lower() for m in impl_methods)
duplicates = {k: v for k, v in impl_counter.items() if v > 1}
print(f'\nDuplicate implementations: {duplicates}')