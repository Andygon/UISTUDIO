@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
set HBDIR=C:\PRG\HB\HB_64_MSVC22
set FWDIR=C:\PRG\FWH\fwh2605\fwh64
set hdir=%HBDIR%
set hdirl=%hdir%\lib\win\msvc64

echo === Compilando módulos Harbour ===

%HBDIR%\bin\win\msvc64\harbour uistudio.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ > comp.log 2> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour AppState.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour MainWindow.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour EditorControl.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour EditorTabs.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour Project.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour ProjectLoader.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour ProjectTree.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour OutputPanel.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour BuildEngine.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

%HBDIR%\bin\win\msvc64\harbour Config.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ >> comp.log 2>> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
type comp.log
type warnings.log

echo === Compilando C a OBJ ===

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ uistudio.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ AppState.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ MainWindow.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ EditorControl.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ EditorTabs.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ Project.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ ProjectLoader.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ ProjectTree.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ OutputPanel.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ BuildEngine.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

cl -TC -W3 -O2 -c -I%hdir%\include -I%FWDIR%\include -D_WIN64 -D__FLAT__ Config.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

echo === Compilando recursos ===

IF EXIST UIStudio.rc rc -r -D__64__ UIStudio

echo === Preparando linkado ===

echo uistudio.obj  > msvc.tmp
echo AppState.obj  >> msvc.tmp
echo MainWindow.obj >> msvc.tmp
echo EditorControl.obj >> msvc.tmp
echo EditorTabs.obj >> msvc.tmp
echo Project.obj >> msvc.tmp
echo ProjectLoader.obj >> msvc.tmp
echo ProjectTree.obj >> msvc.tmp
echo OutputPanel.obj >> msvc.tmp
echo BuildEngine.obj >> msvc.tmp
echo Config.obj >> msvc.tmp

IF EXIST UIStudio.res echo UIStudio.res >> msvc.tmp

REM Librerías FiveWin 64-bit
echo %FWDIR%\lib\FiveH64.lib %FWDIR%\lib\FiveHC64.lib %FWDIR%\lib\libmariadb64.lib >> msvc.tmp
echo %FWDIR%\lib\hbhpdf64.lib >> msvc.tmp
echo %FWDIR%\lib\libhpdf64.lib >> msvc.tmp

REM Librerías Harbour 64-bit MSVC (orden importante: gtgui.lib después de hbrtl/hbvm)
echo %hdirl%\hbcommon.lib  >> msvc.tmp
echo %hdirl%\hbrtl.lib  >> msvc.tmp
echo %hdirl%\hbvm.lib  >> msvc.tmp
echo %hdirl%\gtgui.lib  >> msvc.tmp
echo %hdirl%\hblang.lib  >> msvc.tmp
echo %hdirl%\hbmacro.lib  >> msvc.tmp
echo %hdirl%\hbrdd.lib  >> msvc.tmp
echo %hdirl%\rddntx.lib  >> msvc.tmp
echo %hdirl%\rddcdx.lib  >> msvc.tmp
echo %hdirl%\rddfpt.lib  >> msvc.tmp
echo %hdirl%\hbsix.lib  >> msvc.tmp
echo %hdirl%\hbdebug.lib  >> msvc.tmp
echo %hdirl%\hbpp.lib  >> msvc.tmp
echo %hdirl%\hbcpage.lib  >> msvc.tmp
echo %hdirl%\hbwin.lib  >> msvc.tmp
echo %hdirl%\hbct.lib  >> msvc.tmp
echo %hdirl%\hbziparc.lib >> msvc.tmp
echo %hdirl%\hbmzip.lib >> msvc.tmp
echo %hdirl%\hbzlib.lib >> msvc.tmp
echo %hdirl%\hbpcre.lib >> msvc.tmp
echo %hdirl%\minizip.lib >> msvc.tmp
echo %hdirl%\xhb.lib >> msvc.tmp
echo %hdirl%\hbcplr.lib >> msvc.tmp
echo %hdirl%\png.lib >> msvc.tmp
echo %hdirl%\hbtip.lib >> msvc.tmp
echo %hdirl%\hbzebra.lib >> msvc.tmp
echo %hdirl%\hbcurl.lib >> msvc.tmp
echo %hdirl%\libcurl.lib >> msvc.tmp

REM Librerías Sistema Windows
echo kernel32.lib  >> msvc.tmp
echo user32.lib    >> msvc.tmp
echo gdi32.lib     >> msvc.tmp
echo winspool.lib  >> msvc.tmp
echo comctl32.lib  >> msvc.tmp
echo comdlg32.lib  >> msvc.tmp
echo advapi32.lib  >> msvc.tmp
echo shell32.lib   >> msvc.tmp
echo ole32.lib     >> msvc.tmp
echo oleaut32.lib  >> msvc.tmp
echo uuid.lib      >> msvc.tmp
echo odbc32.lib    >> msvc.tmp
echo odbccp32.lib  >> msvc.tmp
echo iphlpapi.lib  >> msvc.tmp
echo mpr.lib       >> msvc.tmp
echo version.lib   >> msvc.tmp
echo wsock32.lib   >> msvc.tmp
echo msimg32.lib   >> msvc.tmp
echo oledlg.lib    >> msvc.tmp
echo psapi.lib     >> msvc.tmp
echo gdiplus.lib   >> msvc.tmp
echo winmm.lib     >> msvc.tmp
echo vfw32.lib     >> msvc.tmp
echo ws2_32.lib    >> msvc.tmp
echo strmiids.lib  >> msvc.tmp
echo ucrt.lib      >> msvc.tmp
echo UxTheme.lib   >> msvc.tmp

echo === Linkando ===

link @msvc.tmp /nologo /subsystem:windows /NODEFAULTLIB:libucrt /NODEFAULTLIB:msvcrt
IF ERRORLEVEL 1 GOTO LINKERROR

ECHO * Aplicación construida exitosamente: UIStudio.exe *
GOTO EXIT

:COMPILEERROR
type comp.log
type warnings.log
ECHO * Errores de compilación *
GOTO EXIT

:LINKERROR
ECHO * Errores de linkado *
GOTO EXIT

:EXIT