with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Find the line with hb_CallDLL
idx = content.find('hb_CallDLL')
if idx >= 0:
    print("Found at index:", idx)
    print("Context:", repr(content[max(0,idx-50):idx+100]))
else:
    print("Not found")

# Check line 70 area
lines = content.split('\n')
for i, line in enumerate(lines[65:75], 66):
    print(f"Line {i}: {repr(line)}")