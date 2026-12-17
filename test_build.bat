@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%
cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src
hbmk2 test_class_working.prg -comp=msvc -cpu=x86_64 -gui -mt -winuni -inc -otest_class_working -iC:\PRG\FWH\fwh2605\fwh64\include -iC:\PRG\HB\HB_64_MSVC22\include -LC:\PRG\FWH\fwh2605\fwh64\lib -LC:\PRG\HB\HB_64_MSVC22\lib\win\msvc64 -lFiveH64 -lFiveHC64 -lhbhpdf64 -llibhpdf64 -llibmariadb64 -ldflag=/NODEFAULTLIB:libucrt -ldflag=/NODEFAULTLIB:msvcrt -ldflag=ucrt.lib