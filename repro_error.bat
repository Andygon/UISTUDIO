@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
set HBDIR=C:\PRG\HB\HB_64_MSVC22
set FWDIR=C:\PRG\FWH\fwh2605\fwh64
%HBDIR%\bin\win\msvc64\harbour uistudio.prg /n /i%FWDIR%\include;%HBDIR%\include /w /p /d__64__ > comp.log 2> warnings.log
echo EXIT CODE: %ERRORLEVEL%
type comp.log
type warnings.log