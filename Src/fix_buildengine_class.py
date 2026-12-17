content = open('BuildEngine.prg', 'r', encoding='latin-1').read()

old = """    // Cancel
    METHOD Cancel()

ENDCLASS"""

new = """    // Cancel
    METHOD Cancel()
    
    // Helpers
    METHOD GetTempFileName( cPrefix )

ENDCLASS"""

content = content.replace(old, new)

open('BuildEngine.prg', 'w', encoding='latin-1').write(content)
print("Fixed BuildEngine CLASS declaration!")