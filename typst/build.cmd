@echo off
setlocal
pushd "%~dp0" || exit /b 1
if not exist "build\" mkdir "build"
typst compile --font-path font main.typ build/main.pdf
set "code=%errorlevel%"
popd
exit /b %code%
