@echo off
setlocal
pushd "%~dp0" || exit /b 1
if not exist "build\" mkdir "build"
if not exist "build\" goto failed

rem Full build without latexmk or a separate Perl installation.
set "flags=-synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error -output-directory=build"
xelatex %flags% main.tex || goto failed
biber build/main || goto failed
xelatex %flags% main.tex || goto failed
xelatex %flags% main.tex || goto failed
echo PDF: "%CD%\build\main.pdf"
popd
exit /b 0

:failed
echo Build failed. Check build\main.log and build\main.blg.
popd
exit /b 1
