content = open('Project.prg', 'r', encoding='latin-1').read()

# Fix the CLASS declaration - remove duplicate method declarations
# The duplicates are in the "Build" section which duplicates some from "Paths"

old_section = """    // Build
    METHOD GetCompiler()
    METHOD GetArchitecture()
    METHOD GetProfile()
    METHOD GetIncremental()
    METHOD GetThreads()
    
    // Includes/Libs/Defines
    METHOD AddIncludePath( cPath )
    METHOD RemoveIncludePath( cPath )
    METHOD AddLibrary( cLib )
    METHOD RemoveLibrary( cLib )
    METHOD AddDefine( cDefine )
    METHOD RemoveDefine( cDefine )"""

new_section = """    // Includes/Libs/Defines
    METHOD AddIncludePath( cPath )
    METHOD RemoveIncludePath( cPath )
    METHOD AddLibrary( cLib )
    METHOD RemoveLibrary( cLib )
    METHOD AddDefine( cDefine )
    METHOD RemoveDefine( cDefine )"""

content = content.replace(
    """    // Build
    METHOD GetCompiler()
    METHOD GetArchitecture()
    METHOD GetProfile()
    METHOD GetIncremental()
    METHOD GetThreads()
    
    // Includes/Libs/Defines
    METHOD AddIncludePath( cPath )
    METHOD RemoveIncludePath( cPath )
    METHOD AddLibrary( cLib )
    METHOD RemoveLibrary( cLib )
    METHOD AddDefine( cDefine )
    METHOD RemoveDefine( cDefine )""",
    new_section
)

open('Project.prg', 'w', encoding='latin-1').write(content)
print("Fixed CLASS declaration!")