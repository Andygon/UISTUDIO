with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPCHILDREN ),;
                oMenu, NIL, NIL,;
                GetSysColor( 8 ), GetSysColor( 12 ),;  // COLOR_WINDOWTEXT=8, COLOR_APPWORKSPACE=12;
                .F., .F., NIL,;
                NIL, NIL, .F., NIL, NIL, FW_SetUnicode(), 1400, 900 )"""

new = """::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPCHILDREN ),;
                NIL, NIL, NIL,;
                GetSysColor( 8 ), GetSysColor( 12 ),;  // COLOR_WINDOWTEXT=8, COLOR_APPWORKSPACE=12;
                .F., .F., NIL,;
                NIL, NIL, .F., NIL, NIL, FW_SetUnicode(), 1400, 900 )"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')