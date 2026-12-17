# Reemplazar HB_GetExitCode con hb_GetExitCode en BuildEngine.prg
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\BuildEngine.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Reemplazar HB_GetExitCode con hb_GetExitCode
content = content.replace('HB_GetExitCode()', 'hb_GetExitCode()')

# GetFilePath, GetFileExt, GetFileName - estas deberían estar en hbwin.lib
# Si no están, usar funciones compatibles
# Por ahora dejar como están ya que podrían estar en hbwin.lib

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\BuildEngine.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('BuildEngine.prg actualizado')