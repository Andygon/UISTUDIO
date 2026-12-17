content = open('BuildEngine.prg', 'r', encoding='latin-1').read()

# Fix 1: Replace hb_FTempName with hb_TempName
content = content.replace('hb_FTempName', 'hb_TempName')

# Fix 2: Replace hb_Split with StrSplitLines (our custom function)
content = content.replace('hb_Split( cOutput, CRLF )', 'StrSplitLines( cOutput )')

open('BuildEngine.prg', 'w', encoding='latin-1').write(content)
print("Fixed BuildEngine.prg!")