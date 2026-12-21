@echo off
title APK Backup - by Tony (Sahil)
mkdir apk-backup 2>nul
echo Listing user apps...
adb shell pm list packages -3 > apps.txt || goto :err
echo Pulling real APK files. This can take time...
for /f "tokens=2 delims=:" %%p in (apps.txt) do (
for /f "tokens=2 delims=:" %%a in ('adb shell pm path %%p') do (
echo %%p
adb pull %%a apk-backup\%%p.apk
)
)
echo.
echo APK files saved:
dir apk-backup
echo Done. App data is not included, only APK files.
pause
exit /b 0
:err
echo ERROR. Check USB debugging and adb devices.
pause
exit /b 1
