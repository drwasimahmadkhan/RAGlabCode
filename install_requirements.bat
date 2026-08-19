@echo off
title RAG Lab installer
cd /d "%~dp0"

echo.
echo ========================================
echo  RAG Lab - install all packages
echo  About 2 GB. Stay on Wi-Fi.
echo ========================================
echo.

set "PY="
where py >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
    where python >nul 2>&1
    if not errorlevel 1 set "PY=python"
)
if not defined PY (
    echo Python 3.10+ was not found.
    echo Install Python and tick "Add python.exe to PATH".
    goto :fail
)

if exist "venv\Scripts\python.exe" (
    set "VENV_PY=venv\Scripts\python.exe"
    goto :install
)

if not exist "rag_lab" mkdir rag_lab
if not exist "rag_lab\sample_docs" mkdir rag_lab\sample_docs

if not exist "rag_lab\venv\Scripts\python.exe" (
    echo Creating virtual environment in rag_lab\venv ...
    %PY% -m venv rag_lab\venv
    if errorlevel 1 (
        echo Failed to create the virtual environment.
        goto :fail
    )
)
set "VENV_PY=rag_lab\venv\Scripts\python.exe"

:install
echo.
echo Installing into:
echo   %CD%\%VENV_PY%
echo.

"%VENV_PY%" -m pip install --upgrade pip
if errorlevel 1 goto :fail

"%VENV_PY%" -m pip install langchain-community langchain-text-splitters pypdf langchain-huggingface sentence-transformers langchain-chroma chromadb langchain-groq fastapi uvicorn python-multipart python-dotenv
if errorlevel 1 goto :fail

echo.
echo ========================================
echo  Install finished.
echo ========================================
echo Next:
echo   1. Copy 7_things.pdf into rag_lab\sample_docs
echo   2. Open a terminal in rag_lab
echo   3. Run:  venv\Scripts\activate
echo.
pause
exit /b 0

:fail
echo.
echo Install did not finish. Read the error above.
pause
exit /b 1
