with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()
content = content.replace('HB_GetArgs()', 'hb_GetArgs()')
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'w', encoding='utf-8') as f:
    f.write(content)
print('Done')