import re

content = open('Project.prg', 'r', encoding='latin-1').read()

# ============================================================
# STEP 1: Fix CLASS declaration - include ALL unique methods
# ============================================================

# Find the CLASS block
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', content.find('CLASS Project'))
class_block = content[class_start:endclass_pos]

# New CLASS declaration with all unique methods
new_class_block = """CLASS Project
   
   // Identidad
   DATA cName           // Nombre del proyecto
   DATA cType           // Tipo: GUI, CONSOLE, LIB, DLL
   DATA cTarget         // Nombre del ejecutable/biblioteca
   DATA cMainFile       // Archivo principal (entry point)
   DATA cHarbourFlavor  // harbour | xharbour | xharbour.com
   
   // Rutas
   DATA cProjectDir     // Directorio del proyecto (.uip)
   DATA cHarbourRoot    // Harbour root
   DATA cFiveWinRoot    // FiveWin root
   DATA cMSVCRoot       // MSVC root
   DATA cOutputDir      // Directorio de salida
   DATA cIntermediateDir // Directorio intermedio
   
   // Build
   DATA cCompiler       // msvc | bcc | clang
   DATA cArchitecture   // x64 | x86
   DATA cProfile        // Debug | Release | Profile
   DATA lIncremental    // Build incremental
   DATA nThreads        // Jobs paralelos
   
   // Includes
   DATA aIncludePaths   // Paths adicionales
   
   // Librerías
   DATA aLibraries      // Librerías adicionales
   
   // Defines
   DATA aDefines        // Defines del preprocesador
   
   // Archivos
   DATA aFiles          // Archivos del proyecto (relativos)
   
   // Estado
   DATA lModified       // Proyecto modificado
   DATA cFileName       // Ruta completa al .uip
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( cProjectDir, cName )
   
   // Proyecto
   METHOD GetName()
   METHOD GetType()
   METHOD GetTarget()
   METHOD GetMainFile()
   METHOD GetHarbourFlavor()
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
   
   // Archivos
   METHOD GetFiles()
   METHOD AddFile( cFile )
   METHOD RemoveFile( cFile )
   METHOD HasFile( cFile )
   METHOD GetFileCount()
   
   // Paths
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
   METHOD RemoveDefine( cDefine )
   
   // Modificación
   METHOD SetModified( lModified )
   METHOD IsModified()
   METHOD SetName( cName )
   METHOD SetType( cType )
   METHOD SetTarget( cTarget )
   METHOD SetMainFile( cFile )
   METHOD SetHarbourFlavor( cFlavor )
   METHOD SetHarbourRoot( cPath )
   METHOD SetFiveWinRoot( cPath )
   METHOD SetMSVCRoot( cPath )
   METHOD SetOutputDir( cPath )
   METHOD SetIntermediateDir( cPath )
   METHOD SetCompiler( cCompiler )
   METHOD SetArchitecture( cArch )
   METHOD SetProfile( cProfile )
   METHOD SetIncremental( lInc )
   METHOD SetThreads( nThreads )
   
   // Resolución de paths
   METHOD ResolvePath( cRelativePath )
   METHOD GetAbsolutePath( cRelativePath )
   METHOD GetRelativePath( cAbsolutePath )
   
   // Persistencia
   METHOD Save()
   METHOD SaveAs( cFileName )
   
   // Build
   METHOD GetHbmk2CommandLine()
   METHOD GetHbmk2Config()
   
   // Utilidades internas
   METHOD EnsureDirs()
   METHOD MakeDir( cDir )
   METHOD DetectMSVC()
   METHOD GetCmdOutput( cCmd )
   METHOD Load( cFileName )
   METHOD LoadStatic( cFileName )
   METHOD GetHbmk2Config()
   METHOD Directory( cDir )

ENDCLASS"""

# Replace the CLASS block
new_content = content[:class_start] + new_class_block + content[endclass_pos:]

# ============================================================
# STEP 2: Remove duplicate implementations
# ============================================================

# Find all METHOD implementations and keep only the first occurrence
# We'll process the content after ENDCLASS

after_endclass = new_content[endclass_pos + len("ENDCLASS"):]

# Find all METHOD implementations and track which ones we've seen
impl_pattern = re.compile(r'(METHOD\s+(\w+)\s*\(.*?\)\s*CLASS\s+Project\s*\n.*?(?=\n\s*METHOD\s+\w+\s*\(|\n\s*//|\Z))', re.IGNORECASE | re.DOTALL)

seen_methods = set()
kept_impls = []

for match in impl_pattern.finditer(after_endclass):
    method_name = match.group(2).lower()
    full_match = match.group(1)
    
    if method_name not in seen_methods:
        seen_methods.add(method_name)
        kept_impls.append(full_match)
    # else: skip duplicate

# Reconstruct the implementations section
new_impl_section = '\n\n'.join(kept_impls)

# Reconstruct the full content
final_content = new_content[:endclass_pos + len("ENDCLASS")] + '\n\n' + new_impl_section

# Save
open('Project.prg', 'w', encoding='latin-1').write(final_content)
print("Fixed Project.prg comprehensively!")