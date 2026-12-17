@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
hbmk2 test_mainwindow_noincludes.prg -comp=msvc -cpu=x86_64 -gui -mt -winuni -inc -otest_min_noincludes -iC:\PRG\FWH\fwh2605\fwh64\include -iC:\PRG\HB\HB_64_MSVC22\include 2>&1