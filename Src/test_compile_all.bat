@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\AppState.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\MainWindow.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\EditorControl.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\EditorTabs.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\ProjectTree.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\OutputPanel.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\BuildEngine.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\Project.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\ProjectLoader.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\FiveWinStatics.c
cl.exe -nologo -c -O1 -W4 -wd4127 -DUNICODE -IC:\PRG\HB\HB_64_MSVC22\include -IC:\PRG\FWH\fwh2605\fwh64\include .hbmk\win\msvc\HarbourCompatImpl.c