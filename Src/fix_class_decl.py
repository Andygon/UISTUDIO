content = open('Project.prg', 'r', encoding='latin-1').read()

# Find the CLASS declaration block (from "CLASS Project" to "ENDCLASS")
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', class_start)
class_block = content[class_start:endclass_pos]

# In the class block, find the "// Build" section and remove the duplicate methods
# The duplicates are: GetCompiler, GetArchitecture, GetProfile, GetIncremental, GetThreads

# Find the "// Build" comment in the class block
build_pos = class_block.find('// Build')
if build_pos != -1:
    # Find the next section after "// Build" 
    next_section = class_block.find('\n\n', build_pos)
    if next_section == -1:
        next_section = len(class_block)
    
    # The duplicate section is from "// Build" to the blank line before "// Includes/Libs/Defines"
    includes_pos = class_block.find('// Includes/Libs/Defines')
    if includes_pos != -1:
        # Remove the duplicate section
        before = class_block[:build_pos].rstrip()
        after = class_block[includes_pos:]
        new_class_block = before + '\n\n' + after
    else:
        new_class_block = class_block
else:
    new_class_block = class_block

# Replace the class block in the content
new_content = content[:class_start] + new_class_block + content[endclass_pos:]

open('Project.prg', 'w', encoding='latin-1').write(new_content)
print("Fixed CLASS declaration!")