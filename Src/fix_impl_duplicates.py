content = open('Project.prg', 'r', encoding='latin-1').read()

# The issue is duplicate METHOD implementations
# Let's find and remove duplicate implementations
# The duplicates are:
# - GetHarbourRoot, GetFiveWinRoot, GetMSVCRoot, GetOutputDir, GetIntermediateDir
# - GetCompiler, GetArchitecture, GetProfile, GetIncremental, GetThreads
# - GetIncludePaths, GetLibraries, GetDefines
# - GetProjectDir, GetHarbourRoot, GetFiveWinRoot, GetMSVCRoot, GetOutputDir, GetIntermediateDir
# - GetCompiler, GetArchitecture, GetProfile, GetIncremental, GetThreads
# - GetIncludePaths, GetLibraries, GetDefines

# The second set of duplicates starts around line 318 (GetProjectDir again)
# and continues through line 358

# Let's find the second occurrence of "METHOD GetProjectDir() CLASS Project"
# and remove everything from there until the "// Modificación" section

# Find the second occurrence of "METHOD GetProjectDir() CLASS Project"
first_projectdir = content.find('METHOD GetProjectDir() CLASS Project')
second_projectdir = content.find('METHOD GetProjectDir() CLASS Project', content.find('METHOD GetProjectDir() CLASS Project') + 1)

# Find the "Modificación" section
modificacion_pos = content.find('// Modificación')

if second_projectdir != -1 and modificacion_pos != -1 and second_projectdir < modificacion_pos:
    # Remove the duplicate section
    before = content[:second_projectdir].rstrip()
    after = content[modificacion_pos:]
    new_content = before + '\n\n' + after
    
    open('Project.prg', 'w', encoding='latin-1').write(new_content)
    print("Fixed duplicate implementations!")
else:
    print("Could not find the duplicate section")

print("Done!")