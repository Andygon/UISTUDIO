with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    lines = f.readlines()

# Find the ConnectEvents method
start_idx = -1
end_idx = -1
for i, line in enumerate(lines):
    if 'METHOD ConnectEvents() CLASS UIStudioMainWindow' in line:
        start_idx = i
        break

if start_idx == -1:
    print("ConnectEvents method not found!")
    exit(1)

# Find the end of the method (next METHOD or ENDCLASS or //--------)
for i in range(start_idx + 1, len(lines)):
    line = lines[i].strip()
    if line.startswith('METHOD ') or line.startswith('ENDCLASS') or line.startswith('//-'):
        end_idx = i
        break

if end_idx == -1:
    print("End of method not found!")
    exit(1)

print(f"Found ConnectEvents at lines {start_idx+1} to {end_idx}")

# Replace the method
new_method_lines = [
    "METHOD ConnectEvents() CLASS UIStudioMainWindow\n",
    "   LOCAL hTest\n",
    "\n",
    "   // Debug: ConnectEvents called\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"ConnectEvents started at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   // Debug before bResized\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"Before bResized at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   // FiveWin x64 events:\n",
    "   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3\n",
    "   // bQueryClose: called before close, return .T. to allow or .F. to cancel\n",
    "   // bLostFocus: no params - window deactivation (save config here as fallback)\n",
    "   // bGotFocus: no params - window activation\n",
    "   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }\n",
    "\n",
    "   // Debug after bResized\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"After bResized at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   ::bQueryClose := {|oSelf| \n",
    "       hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt\", 0 )\n",
    "       IF hTest >= 0\n",
    "          FWrite( hTest, \"bQueryClose called at \" + Time() + CRLF )\n",
    "          FClose( hTest )\n",
    "       ENDIF\n",
    "       RETURN ::OnClose() \n",
    "    }\n",
    "\n",
    "   // Debug after bQueryClose\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bqueryclose.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"After bQueryClose at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   ::bLostFocus := {|| ::OnLostFocus() }\n",
    "\n",
    "   // Debug after bLostFocus\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_blostfocus.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"After bLostFocus at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   ::bGotFocus := {|| ::OnActivate() }\n",
    "\n",
    "   // Debug after bGotFocus\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bgotfocus.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"After bGotFocus at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "\n",
    "   // Debug: ConnectEvents completed\n",
    "   hTest := FCreate( \"C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt\", 0 )\n",
    "   IF hTest >= 0\n",
    "      FWrite( hTest, \"ConnectEvents completed at \" + Time() + CRLF )\n",
    "      FClose( hTest )\n",
    "   ENDIF\n",
    "RETURN NIL\n"
]

# Replace the lines
lines[start_idx:end_idx] = new_method_lines

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.writelines(lines)

print('Done')