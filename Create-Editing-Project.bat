@echo off
title Video Editing Project Organizer
cd /d "%~dp0"

echo Creating editing project folders...

for %%F in (
    "01_Footage"
    "02_Audio"
    "03_Music"
    "04_Sound_Effects"
    "05_Graphics"
    "06_Premiere_Pro"
    "07_After_Effects"
    "08_Proxies"
    "09_Exports"
    "10_Final_Delivery"
) do (
    if not exist "%%~F\" (
        mkdir "%%~F" || goto error
    )
)

echo Project folders created successfully!
pause
exit /b 0

:error
echo Unable to create folder. Check permissions.
pause
exit /b 1
