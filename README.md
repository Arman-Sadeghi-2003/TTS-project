# English and Persian Text-to-Speech

Turn English or Persian text into an MP3 on Windows. The tool accepts text typed on the command line or loaded from a UTF-8 file, and can save an optional SRT subtitle file.

**This is an online tool.** It uses [edge-tts](https://github.com/rany2/edge-tts), which sends text to Microsoft's online speech service. An internet connection is required. Don't submit confidential text.

## Quick start on Windows

Use an existing Python 3.10+ installation. Open PowerShell in this project folder, then run:

```powershell
$project = (Get-Location).Path
$env:PIP_CACHE_DIR = Join-Path $project 'cache\pip'
$env:TEMP = Join-Path $project 'cache\temp'
$env:TMP = $env:TEMP
$env:PYTHONPYCACHEPREFIX = Join-Path $project 'cache\pycache'
New-Item -ItemType Directory -Force $env:TEMP | Out-Null
python -m venv .\venv
.\venv\Scripts\python.exe -m pip install -r .\requirements.txt
```

Python is not bundled. These steps install packages into the project's virtual environment without requiring a global pip install or a system PATH change. The environment settings apply to the current PowerShell session. If you move an existing checkout, recreate its virtual environment at the new location rather than moving the venv.

## Make your first audio files

```powershell
.\run.bat --lang en --text "Hello, world."
.\run.bat --lang fa --file .\input\sample_fa.txt --subs
```

Look in the `output\` folder for the generated MP3 and, with `--subs`, the SRT file. The examples use the script's default voices. To see the Persian voices the service currently returns, run `.\run.bat --list-voices --lang fa`. Run `.\run.bat --help` for rate, pitch, volume, custom voices, and more.

The launcher resolves paths relative to its own folder, so the checkout does not need to be on a particular drive. Relative input and output paths are interpreted from the project folder. Use an absolute path for files elsewhere.
