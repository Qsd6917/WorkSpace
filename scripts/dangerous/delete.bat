@echo off
echo Deleting algorithmic-sanctuary folder...
timeout 5 /nobreak >nul

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..\..") do set "WORKSPACE_ROOT=%%~fI"
set "TARGET_DIR=%WORKSPACE_ROOT%\algorithmic-sanctuary"
set "TEMP_DIR=%WORKSPACE_ROOT%\temp_empty"

REM Create empty temp directory
mkdir "%TEMP_DIR%" 2>nul

REM Use robocopy to delete the directory (mirroring empty directory over target)
robocopy "%TEMP_DIR%" "%TARGET_DIR%" /MIR /R:0 /W:0

REM Delete the now-empty directory
rmdir /S /Q "%TARGET_DIR%" 2>nul
if exist "%TARGET_DIR%" (
    echo Failed to delete algorithmic-sanctuary folder. Please close any processes using it and try again.
) else (
    echo Deleted algorithmic-sanctuary successfully
)

REM Cleanup
rmdir /S /Q "%TEMP_DIR%" 2>nul
