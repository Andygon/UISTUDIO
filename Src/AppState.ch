// UIStudio IDE - AppState Interface
// Declaración de interfaz para uso en múltiples módulos (sin implementación)

#ifndef APPSTATE_CH
#define APPSTATE_CH

// Variable global singleton (accesible vía GetAppState())
// EXTERNAL oUIAppState  -- ya no se usa, se accede vía GetAppState()

// Métodos accesibles desde otros módulos (documentación)
// GetAppState():GetHBRoot()
// GetAppState():GetFWRoot()
// GetAppState():GetMSVCRoot()
// GetAppState():GetScintillaDLL()
// GetAppState():SetScintillaDLL( cPath )
// GetAppState():AddMRUFile( cFile )
// GetAppState():AddMRUProject( cProject )
// GetAppState():GetMRUFiles()
// GetAppState():GetMRUProjects()
// GetAppState():GetCurrentProjectPath()
// GetAppState():SetCurrentDir( cDir )
// GetAppState():GetCurrentDir()
// GetAppState():LoadConfig()
// GetAppState():SaveConfig()
// GetAppState():SaveLayout( oMainWindow )
// GetAppState():RestoreLayout( oMainWindow )
// GetAppState():GetTreeWidth() -> nTreeWidth
// GetAppState():GetOutputHeight() -> nOutputHeight
// GetAppState():IsDarkMode() -> lDarkMode
// GetAppState():GetDefaultProfile() -> cDefaultProfile
// GetAppState():GetDefaultCompiler() -> cDefaultCompiler
// GetAppState():GetDefaultArch() -> cDefaultArch

#endif // APPSTATE_CH