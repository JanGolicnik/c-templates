@echo off
setlocal EnableDelayedExpansion

set "CONFIG=%1"
if "%CONFIG%"=="" set "CONFIG=debug"

set "PROJECTS=printccy\examples ripple\examples\wgpu misterbuilder flos"

set /a PASS=0
set /a FAIL=0
set /a SKIP=0

for %%P in (%PROJECTS%) do (
    echo ===== Project: %%P =====

    pushd "%%P"

    echo [STATUS] starting build...
    call build.bat %CONFIG%
    if errorlevel 1 (
        echo [FAIL] build failed !
        set /a FAIL+=1
    ) else (
        echo [OK] build succeeded !
        echo [STATUS] starting compile...
        call compile.bat %CONFIG% norun
        if errorlevel 1 (
            echo [FAIL] compile failed !
            set /a FAIL+=1
        ) else (
            echo [OK] compile succeeded !
            set /a PASS+=1
        )
    )

    popd
    echo.
)

echo ===== Project: %%P =====
echo OK   : !PASS!
echo FAIL : !FAIL!
echo SKIP : !SKIP!
echo ========================

endlocal
