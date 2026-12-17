@echo off
REM UIStudio IDE Build using hbmk2
REM Harbour + FiveWin 64-bit + MSVC22

@echo off
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64
set PATH=C:\PRG\HB\HB_64_MSVC22\bin\win\msvc64;%PATH%

cd /d C:\PRG\XDCODE\PRJ\UISTUDIO\Src

REM Clean previous build artifacts (optional)
IF EXIST .hbmk rd /s /q .hbmk 2>nul
IF EXIST *.obj del *.obj 2>nul
IF EXIST *.c del *.c 2>nul
IF EXIST *.ppo del *.ppo 2>nul
IF EXIST *.log del *.log 2>nul
IF EXIST *.tmp del *.tmp 2>nul
IF EXIST *.res del *.res 2>nul
IF EXIST test_hbclass* del test_hbclass.* 2>nul

ECHO ================================================================
ECHO  UIStudio IDE Build x64 - Harbour + FiveWin + MSVC22 (hbmk2)
ECHO ================================================================

hbmk2 uistudio.hbp -comp=msvc -cpu=x86_64 -gui -mt -winuni -inc ^
    -iC:\PRG\FWH\fwh2605\fwh64\include -iC:\PRG\HB\HB_64_MSVC22\include ^
    -LC:\PRG\FWH\fwh2605\fwh64\lib -LC:\PRG\HB\HB_64_MSVC22\lib\win\msvc64 ^
    -lFiveH64 -lFiveHC64 -lhbhpdf64 -llibhpdf64 -llibmariadb64 ^
    -ldflag=/NODEFAULTLIB:libucrt -ldflag=/NODEFAULTLIB:msvcrt -ldflag=ucrt.lib

IF ERRORLEVEL 1 (
    ECHO.
    ECHO ************************************************************
    ECHO * Error de compilación
    ECHO ************************************************************
    EXIT /B 1
)

ECHO.
ECHO ************************************************************
ECHO * Compilación exitosa: UIStudio.exe
ECHO ************************************************************
IF EXIST UIStudio.exe (
    ECHO Ejecutable: %CD%\UIStudio.exe
    ECHO Tamaño: %~zUIStudio.exe bytes
)

ECHO.
ECHO Para ejecutar: UIStudio.exe