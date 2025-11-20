@echo off
setlocal

set configuration=debug
if "%1"=="release" (
    set configuration=release
)

set build_dir=build\%configuration%

if not exist %build_dir% (
   build.bat %configuration%
)

copy /Y "copy_at_compile.file" %build_dir%\

cd %build_dir%

if exist lib_template_test.exe (
   del lib_template_test.exe
)

make

if "%2"=="" (
if exist lib_template_test.exe (
   gdb -batch -ex "set logging on" -ex run -ex "bt full" -ex quit --args lib_template_test
)
)

cd ../..
endlocal & exit /b %BUILD_RESULT%
