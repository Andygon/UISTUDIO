content = open('EditorTabs.prg', 'r', encoding='latin-1').read()
idx = content.find('METHOD OnTabClick')
print(repr(content[idx:idx+200]))