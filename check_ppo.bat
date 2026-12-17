@echo off
del C:\PRG\XDCODE\PRJ\UISTUDIO\Src\*.ppo 2>nul
call C:\PRG\XDCODE\PRJ\UISTUDIO\test_hbmk2_build.bat > build_output.txt 2>&1
findstr /i "OAPPSTATE" C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.ppo
findstr /i "OAPPSTATE" C:\PRG\XDCODE\PRJ\UISTUDIO\Src\.hbmk\win\msvc\uistudio.c