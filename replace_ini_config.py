# Reemplazar IniRead/IniWrite con TINI class en Config.prg
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\Config.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Reemplazar Read method
old_read = '''METHOD Read( cKey, cDefault, cSection ) CLASS Config
   LOCAL cValue
   
   IF Empty( cSection )
      cSection := ::cSection
   ENDIF
   
   cValue := IniRead( cSection, cKey, cDefault )
   
RETURN cValue'''

new_read = '''METHOD Read( cKey, cDefault, cSection ) CLASS Config
   LOCAL cValue
   LOCAL oIni := TINI():New( ::cIniFile )
   
   IF Empty( cSection )
      cSection := ::cSection
   ENDIF
   
   cValue := oIni:Read( cSection, cKey, cDefault )
   oIni:Destroy()
   
RETURN cValue'''

content = content.replace(old_read, new_read)

# Reemplazar Write method
old_write = '''METHOD Write( cKey, cValue, cSection ) CLASS Config
   IF Empty( cSection )
      cSection := ::cSection
   ENDIF
   
   IniWrite( cSection, cKey, cValue )
   
RETURN .T.'''

new_write = '''METHOD Write( cKey, cValue, cSection ) CLASS Config
   LOCAL oIni := TINI():New( ::cIniFile )
   
   IF Empty( cSection )
      cSection := ::cSection
   ENDIF
   
   oIni:Write( cSection, cKey, cValue )
   oIni:Destroy()
   
RETURN .T.'''

content = content.replace(old_write, new_write)

# Reemplazar ReadArray method
old_readarray = '''METHOD ReadArray( cKey, cSection ) CLASS Config
   LOCAL aResult := {}
   LOCAL i := 1
   LOCAL cVal
   
   DO WHILE .T.
      cVal := ::Read( cKey + Str( i ), "", cSection )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( aResult, cVal )
      i++
   ENDDO
   
RETURN aResult'''

new_readarray = '''METHOD ReadArray( cKey, cSection ) CLASS Config
   LOCAL aResult := {}
   LOCAL i := 1
   LOCAL cVal
   
   DO WHILE .T.
      cVal := ::Read( cKey + Str( i ), "", cSection )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( aResult, cVal )
      i++
   ENDDO
   
RETURN aResult'''

content = content.replace(old_readarray, new_readarray)

# Reemplazar WriteArray method
old_writearray = '''METHOD WriteArray( cKey, aValue, cSection ) CLASS Config
   LOCAL i
   
   // Limpiar existentes
   i := 1
   DO WHILE .T.
      IF Empty( ::Read( cKey + Str( i ), "", cSection ) )
         EXIT
      ENDIF
      IniWrite( cSection, cKey + Str( i ), "" )
      i++
   ENDDO
   
   // Escribir nuevos
   FOR i := 1 TO Len( aValue )
      ::Write( cKey + Str( i ), aValue[ i ], cSection )
   NEXT
   
RETURN .T.'''

new_writearray = '''METHOD WriteArray( cKey, aValue, cSection ) CLASS Config
   LOCAL i
   
   // Limpiar existentes
   i := 1
   DO WHILE .T.
      IF Empty( ::Read( cKey + Str( i ), "", cSection ) )
         EXIT
      ENDIF
      ::Write( cSection, cKey + Str( i ), "" )
      i++
   ENDDO
   
   // Escribir nuevos
   FOR i := 1 TO Len( aValue )
      ::Write( cKey + Str( i ), aValue[ i ], cSection )
   NEXT
   
RETURN .T.'''

content = content.replace(old_writearray, new_writearray)

# Reemplazar GetMRUFiles
old_getmru = '''METHOD GetMRUFiles() CLASS Config
   RETURN ::ReadArray( "MRUFile", HBIDE_INI_SECTION_MAIN )'''

new_getmru = '''METHOD GetMRUFiles() CLASS Config
   RETURN ::ReadArray( "MRUFile", HBIDE_INI_SECTION_MAIN )'''

content = content.replace(old_getmru, new_getmru)

# Reemplazar SetMRUFiles
old_setmru = '''METHOD SetMRUFiles( aFiles ) CLASS Config
   ::WriteArray( "MRUFile", aFiles, HBIDE_INI_SECTION_MAIN )'''

new_setmru = '''METHOD SetMRUFiles( aFiles ) CLASS Config
   ::WriteArray( "MRUFile", aFiles, HBIDE_INI_SECTION_MAIN )'''

content = content.replace(old_setmru, new_setmru)

# Reemplazar GetMRUProjects
old_getmrup = '''METHOD GetMRUProjects() CLASS Config
   RETURN ::ReadArray( "MRUProject", HBIDE_INI_SECTION_MAIN )'''

new_getmrup = '''METHOD GetMRUProjects() CLASS Config
   RETURN ::ReadArray( "MRUProject", HBIDE_INI_SECTION_MAIN )'''

content = content.replace(old_getmrup, new_getmrup)

# Reemplazar SetMRUProjects
old_setmrup = '''METHOD SetMRUProjects( aProjects ) CLASS Config
   ::WriteArray( "MRUProject", aProjects, HBIDE_INI_SECTION_MAIN )'''

new_setmrup = '''METHOD SetMRUProjects( aProjects ) CLASS Config
   ::WriteArray( "MRUProject", aProjects, HBIDE_INI_SECTION_MAIN )'''

content = content.replace(old_setmrup, new_setmrup)

# Reemplazar los métodos que usan IniRead/IniWrite directamente
# Read method calls inside Config methods
content = content.replace('IniRead( cSection, cKey, cDefault )', 'oIni:Read( cSection, cKey, cDefault )')
content = content.replace('IniWrite( cSection, cKey, cValue )', 'oIni:Write( cSection, cKey, cValue )')

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\Config.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Config.prg actualizado')