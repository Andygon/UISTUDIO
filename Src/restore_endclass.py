import re

content = open('Project.prg', 'r', encoding='latin-1').read()

# Find the end of CLASS declaration - it should be before "//----------------------------------------------------------------------------//\n// Constructor"
# The CLASS declaration ends at "METHOD Directory( cDir )" line 135 in the original
# We need to add ENDCLASS before the "//----------------------------------------------------------------------------//\n// Constructor" section

# Find the constructor comment section
constructor_pos = content.find('//----------------------------------------------------------------------------//\n// Constructor')
if constructor_pos == -1:
    constructor_pos = content.find('//----------------------------------------------------------------------------//\n// Constructor')

if constructor_pos != -1:
    # Insert ENDCLASS before the constructor section
    new_content = content[:constructor_pos] + "ENDCLASS\n\n" + content[constructor_pos:]
    open('Project.prg', 'w', encoding='latin-1').write(new_content)
    print("Restored ENDCLASS!")
else:
    print("Could not find constructor section")

print("Done!")