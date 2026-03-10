@echo off
echo Deleting algorithmic-sanctuary folder...
timeout 5 /nobreak >nul

REM Create empty temp directory
mkdir "D:\WorkSpace\temp_empty" 2>nul

REM Use robocopy to delete the directory (mirroring empty directory over target)
robocopy "D:\WorkSpace\temp_empty" "D:\WorkSpace\algorithmic-sanctuary" /MIR /R:0 /W:0

REM Delete the now-empty directory
rmdir /S /Q "D:\WorkSpace\algorithmic-sanctuary" 2>nul
if exist "D:\WorkSpace\algorithmic-sanctuary" (
    echo Failed to delete algorithmic-sanctuary folder. Please close any processes using it and try again.
) else (
    echo Deleted algorithmic-sanctuary successfully
)

REM Cleanup
rmdir /S /Q "D:\WorkSpace\temp_empty" 2>nul
