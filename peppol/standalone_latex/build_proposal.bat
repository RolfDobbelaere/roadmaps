@echo off
setlocal

rem Change to the directory of this script
pushd "%~dp0"

rem Check if xelatex is available
where xelatex >nul 2>&1
if errorlevel 1 (
    echo ERROR: xelatex not found in PATH.
    echo.
    echo Please ensure XeLaTeX is installed and in your PATH.
    echo Common locations:
    echo   - MiKTeX: C:\Program Files\MiKTeX\miktex\bin\x64\xelatex.exe
    echo   - TeX Live: C:\texlive\YYYY\bin\windows\xelatex.exe
    echo.
    echo You can also try adding the LaTeX bin directory to your PATH.
    popd
    exit /b 1
)

echo Compiling PROJECT_PROPOSAL_PEPPOL.tex with XeLaTeX...
echo.

rem Compile with XeLaTeX (required because fontspec is used)
rem Run twice to ensure TOC and references are up to date
xelatex -interaction=nonstopmode -halt-on-error PROJECT_PROPOSAL_PEPPOL.tex
if errorlevel 1 goto :err

xelatex -interaction=nonstopmode -halt-on-error PROJECT_PROPOSAL_PEPPOL.tex
if errorlevel 1 goto :err

rem Check if PDF was created
if not exist "PROJECT_PROPOSAL_PEPPOL.pdf" (
    echo ERROR: PDF file was not created despite successful compilation.
    popd
    exit /b 1
)

echo.
echo ===============================
echo PDF build succeeded:
echo   %~dp0PROJECT_PROPOSAL_PEPPOL.pdf
echo ===============================
popd
exit /b 0

:err
echo.
echo ===============================
echo Build failed. Check the log above for errors.
echo ===============================
popd
exit /b 1

