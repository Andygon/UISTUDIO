content = open('EditorControl.prg', 'r', encoding='latin-1').read()

# The duplicate section starts with "    // Keywords" (second occurrence) and ends before "ENDCLASS"
old_section = """    // Keywords
    METHOD GetHarbourKeywords()
    METHOD GetFiveWinCommands()
    METHOD GetFiveWinClasses()
    METHOD GetPreprocessorKeywords()
    METHOD GetOperatorKeywords()
    
    // Eventos Scintilla
    METHOD OnCharAdded( nChar )
    METHOD OnUpdateUI()
    METHOD OnModifyAttempt()
    METHOD OnMarginClick( nMargin, nPos )
    METHOD OnDwellStart( nPos, nLine )
    METHOD OnKeyDown( nKey, nFlags )
    
    // Resize
    METHOD OnResize()
    
    // Status bar
    METHOD UpdateStatusBar()
    
    // Focus
    METHOD SetFocus()
    
    // Tab title
    METHOD GetTabTitle()
    
    // Diálogo personalizado para entrada de texto
    METHOD InputDialog( cPrompt, cTitle, cDefault )
ENDCLASS"""

new_section = "ENDCLASS"

content = content.replace(old_section, new_section)

open('EditorControl.prg', 'w', encoding='latin-1').write(content)
print("Done!")