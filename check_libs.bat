@echo off
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
echo === hbrtl.lib exports ===
dumpbin /exports C:\PRG\HB\HB_64_MSVC22\lib\win\msvc64\hbrtl.lib | findstr /i "GETARGS CALLDLL GETEXITCODE"
echo.
echo === hbvm.lib exports ===
dumpbin /exports C:\PRG\HB\HB_64_MSVC22\lib\win\msvc64\hbvm.lib | findstr /i "GETEXITCODE"
echo.
echo === hbwin.lib exports ===
dumpbin /exports C:\PRG\FWH\fwh2605\fwh64\lib\FiveH64.lib | findstr /i "TMLE TCOLUMN TCColumn"
echo.
echo === FiveH64.lib exports ===
dumpbin /exports C:\PRG\FWH\fwh2605\fwh64\lib\FiveH64.lib | findstr /i "TMLE TCOLUMN TCColumn"