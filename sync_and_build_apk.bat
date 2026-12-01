@echo off
cd /d "%~dp0"
echo Syncing game files to www...
copy /Y "..\build_your_career.html" "www\index.html" >nul
copy /Y "..\three.min.js" "www\three.min.js" >nul
copy /Y "..\dls_visuals.js" "www\dls_visuals.js" >nul
copy /Y "..\ai_tactics.js" "www\ai_tactics.js" >nul
copy /Y "..\player_pro_rig.js" "www\player_pro_rig.js" >nul

call npx cap sync android

where java >nul 2>&1
if errorlevel 1 (
  echo.
  echo [!] Java JDK and Android Studio/SDK are not installed on this PC yet.
  echo Open "apk_project\android" in Android Studio and click: Build ^> Build APK(s)
  echo Or use apk_project\www with Website 2 APK Builder / WebIntoApp.
  pause
  exit /b 1
)

cd android
call gradlew.bat assembleDebug
if errorlevel 1 (
  echo Build failed. Make sure Android SDK is configured in local.properties or ANDROID_HOME.
  pause
  exit /b 1
)
echo.
echo APK ready at: android\app\build\outputs\apk\debug\app-debug.apk
pause
