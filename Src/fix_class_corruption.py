content = open('Project.prg', 'r', encoding='latin-1').read()

# Fix the corrupted CLASS declaration
# Line 64 has just "M" - replace with proper method declaration
# Line 66 has "METHOD GetCompiler()" without proper indentation

old = """    METHOD GetOutputDir()
    M

METHOD GetCompiler()
    METHOD GetArchitecture()"""

new = """    METHOD GetOutputDir()
    METHOD GetIntermediateDir()

    METHOD GetCompiler()
    METHOD GetArchitecture()"""

content = content.replace(old, new)

open('Project.prg', 'w', encoding='latin-1').write(content)
print("Fixed CLASS declaration corruption!")