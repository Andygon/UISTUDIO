with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Fix bQueryClose to bValid
content = content.replace('::bQueryClose :=', '::bValid :=')
content = content.replace('bQueryClose:', 'bValid:')
content = content.replace('test_bqueryclose.txt', 'test_bvalid.txt')
content = content.replace('test_connectevents_bqueryclose.txt', 'test_connectevents_bvalid.txt')
content = content.replace('After bQueryClose', 'After bValid')

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')