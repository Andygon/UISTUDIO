import re

content = open('Project.prg', 'r', encoding='latin-1').read()

# Find the CLASS block
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', content.find('CLASS Project'))

# New complete CLASS declaration with all unique methods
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
   METHOD GetHbmk2CommandLine()
   METHOD GetHbmk2Config()
   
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

# Find CLASS block
class_start = content.find('CLASS Project')
endclass_pos = content.find('ENDCLASS', content.find('CLASS Project'))

# Replace CLASS block
new_content = content[:class_start] + new_class_block + content[endclass_pos + len("ENDCLASS"):]

open('Project.prg', 'w', encoding='latin-1').write(content)
print("Fixed CLASS declaration!")