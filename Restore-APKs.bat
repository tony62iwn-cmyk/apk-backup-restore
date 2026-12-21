@echo off
title APK Restore - by Tony (Sahil)
echo Installing APKs from apk-backup folder...
for %%f in (apk-backup\*.apk) do (
echo %%f
adb install -r "%%f"
)
echo Done. Open apps and login again. App data was not backed up.
pause
