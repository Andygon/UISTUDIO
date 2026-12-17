content = open('MainWindow.prg', 'r', encoding='latin-1').read()
idx = content.find('METHOD OnEditorTabChange')
segment = content[idx:idx+100]
print("Segment bytes:")
for i, ch in enumerate(segment):
    print(f"  {i}: {ord(ch):3d} ({repr(ch)})")