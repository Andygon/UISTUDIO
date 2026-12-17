@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
set HBDIR=C:\PRG\HB\HB_64_MSVC22
set FWDIR=C:\PRG\FWH\fwh2605\fwh64
set hdir=%HBDIR%
set hdirl=%hdir%\lib\win\msvc64

echo === Compilando test_write ===
%hdir%\bin\win\msvc64\hbmk2.exe test_write.prg -comp=msvc -cpu=x86_64
IF ERRORLEVEL 1 GOTO COMPILEERROR

IF EXIST test_write.exe (
   ECHO * test_write.exe construida exitosamente *
) ELSE (
   ECHO * ERROR: No se genero test_write.exe *
)

GOTO EXIT

:COMPILEERROR
ECHO * Errores de compilación *
GOTO EXIT

:EXIT