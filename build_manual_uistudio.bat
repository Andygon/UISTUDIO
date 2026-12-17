@echo off
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
set HBDIR=C:\PRG\HB\HB_64_MSVC22
set FWDIR=C:\PRG\FWH\fwh2605\fwh64
set hdir=%HBDIR%
set hdirl=%hdir%\lib\win\msvc64

echo === Compilando UIStudio con hbmk2 ===
%hdir%\bin\win\msvc64\hbmk2.exe uistudio.hbp > build.log 2> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
@type build.log
@type warnings.log

IF EXIST UIStudio.exe (
   ECHO * UIStudio.exe construida exitosamente *
) ELSE (
   ECHO * ERROR: No se genero UIStudio.exe *
)

GOTO EXIT

:COMPILEERROR
@type build.log
@type warnings.log
ECHO * Errores de compilación *
GOTO EXIT

:EXIT