@echo off
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
set HBDIR=C:\PRG\HB\HB_64_MSVC22
set FWDIR=C:\PRG\FWH\fwh2605\fwh64
%HBDIR%\bin\win\msvc64\harbour test_hbclass.prg /n /i%FWDIR%\include;%HBDIR%\include;%HBDIR%\include\hbclass.ch /w /p /d__64__