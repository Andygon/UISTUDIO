content = open('Project.prg', 'r', encoding='latin-1').read()

# Fix the CLASS declaration - remove duplicate method declarations
# The duplicates are:
# - GetCompiler(), GetArchitecture(), GetProfile(), GetIncremental(), GetThreads() declared twice
# - GetHarbourRoot(), GetFiveWinRoot(), GetMSVCRoot(), GetOutputDir(), GetIntermediateDir() declared twice

old_class_decl = """    // Paths
    METHOD GetProjectDir()
    METHOD GetHarbourRoot()
    METHOD GetFiveWinRoot()
    METHOD GetMSVCRoot()
    METHOD GetOutputDir()
    METHOD GetIntermediateDir()
    METHOD GetCompiler()
    METHOD GetArchitecture()
    METHOD GetProfile()
    METHOD GetIncremental()
    METHOD GetThreads()
    METHOD GetIncludePaths()
    METHOD GetLibraries()
    METHOD GetDefines()
    
    // Build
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

new_class_decl = """    // Paths
    METHOD GetProjectDir()
    METHOD GetHarbourRoot()
    METHOD GetFiveWinRoot()
    METHOD GetMSVCRoot()
    METHOD GetOutputDir()
    METHOD GetIntermediateDir()
    METHOD GetCompiler()
    METHOD GetArchitecture()
    METHOD GetProfile()
    METHOD GetIncremental()
    METHOD GetThreads()
    METHOD GetIncludePaths()
    METHOD GetLibraries()
    METHOD GetDefines()
    
    // Includes/Libs/Defines
    METHOD AddIncludePath( cPath )
    METHOD RemoveIncludePath( cPath )
    METHOD AddLibrary( cLib )
    METHOD RemoveLibrary( cLib )
    METHOD AddDefine( cDefine )
    METHOD RemoveDefine( cDefine )"""

content = content.replace(old_class_decl, new_class_decl)

open('Project.prg', 'w', encoding='latin-1').write(content)
print("Fixed CLASS declaration!")