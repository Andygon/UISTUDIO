@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64
set PATH=%PATH%;C:\PRG\HB\HB_64_MSVC22\bin
hbmk2 uistudio.hbp -comp=msvc -cpu=x86_64