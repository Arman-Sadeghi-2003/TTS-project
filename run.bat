@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem Resolve the project folder relative to this launcher.
pushd "%~dp0" || exit /b 1
set "PROJECT=%CD%"
set "PIP_CACHE_DIR=%PROJECT%\cache\pip"
set "TEMP=%PROJECT%\cache\temp"
set "TMP=%TEMP%"
set "PYTHONPYCACHEPREFIX=%PROJECT%\cache\pycache"
set "PYTHONUTF8=1"

if not exist "%PROJECT%\venv\Scripts\python.exe" (
    >&2 echo Virtual environment not found. See README.md for setup.
    popd
    exit /b 1
)

if not exist "%TEMP%\." (
    mkdir "%TEMP%"
    if errorlevel 1 (
        >&2 echo Could not create the project temp folder.
        popd
        exit /b 1
    )
)

"%PROJECT%\venv\Scripts\python.exe" "%PROJECT%\tts.py" %*
set "STATUS=%ERRORLEVEL%"
popd
exit /b %STATUS%
