@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64\hbmk2.exe test_tini.prg -iC:\PRG\FWH\fwh2605\fwh64\include -run 2>&1