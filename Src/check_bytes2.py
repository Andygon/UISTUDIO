content = open('MainWindow.prg', 'r', encoding='latin-1').read()
idx = content.find('METHOD OnEditorTabChange')
# Go back to find the start of the line
start = idx
while start > 0 and content[start-1] != '\n':
    start -= 1
segment = content[start:start+120]
print("Segment bytes from line start:")
for i, ch in enumerate(segment):
    print(f"  {i}: {ord(ch):3d} ({repr(ch)})")