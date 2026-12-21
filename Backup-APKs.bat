@echo off
title APK Backup - by Tony (Sahil)
mkdir apk-backup 2>nul
echo Listing user apps...
adb shell pm list packages -3 > apps.txt
echo Apps list saved in apps.txt
echo Pulling APK paths...
for /f "tokens=2 delims=:" %%p in (apps.txt) do (
adb shell pm path %%p >> paths.txt
)
echo Done. Check apps.txt and paths.txt
pause
