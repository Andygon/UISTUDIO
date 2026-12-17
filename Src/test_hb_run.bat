@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64\hbrun.exe test_hb.prg 2>&1