[](introduction.htm)[](image.htm)[](listbox.htm)
| InI | TopPreviousNext |
| --- | --- |

| Managing an INI fileINI<oIni>;[ FILE | FILENAME | DISK<cIniFile>]GET<uVar>;[ SECTION<cSection>] ;[ ENTRY<cEntry>] ;[ DEFAULT<uDefault>] ;[ OF | INI<oIni>]SET;[ SECTION<cSection>] ;[ ENTRY<cEntry>] ;[ TO<uVal>] ;[ OF | INI<oIni>]ENDINI<oIni>A reference to the INI Object.<cIniFile>The name of the INI file.<uVar>A variable with the value loaded from the INI file. This value gets automatically converted to the type of the variable. So it is important to properly initialize the variable before loading its value.<cEntry>Entry=Value<cSection>[SECTION] -Typical formats inside .INI-<uDefault>A default value to use when that Entry is not found.<uVal>The new value to set. |
| --- |