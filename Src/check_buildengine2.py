content = open('BuildEngine.prg', 'r', encoding='latin-1').read()
lines = content.split('\n')
for i, line in enumerate(lines):
    if 'hb_Split(' in line or 'StrSplitLines(' in line:
        print(f"Line {i+1}: {line.strip()}")