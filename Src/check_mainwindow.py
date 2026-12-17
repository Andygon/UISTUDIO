content = open('MainWindow.prg', 'r', encoding='latin-1').read()
idx = content.find('METHOD OnEditorTabChange')
print(repr(content[idx:idx+100]))