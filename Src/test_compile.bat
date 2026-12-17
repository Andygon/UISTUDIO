@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\uistudio.c