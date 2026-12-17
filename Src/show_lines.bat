@echo off
setlocal enabledelayedexpansion
set count=0
for /f "usebackq delims=" %%a in ("C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg") do (
    set /a count+=1
    if !count! geq 1045 if !count! leq 1065 (
        echo !count!: %%a
    )
)