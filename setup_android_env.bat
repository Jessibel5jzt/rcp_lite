@echo off
echo Setting up Android development environment...

set JAVA_HOME=D:\Unity\Editor\2022.3.20f1c1\Editor\Data\PlaybackEngines\AndroidPlayer\OpenJDK
set ANDROID_HOME=D:\Unity\Editor\2022.3.20f1c1\Editor\Data\PlaybackEngines\AndroidPlayer\SDK
set PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%ANDROID_HOME%\cmdline-tools\6.0\bin;%PATH%

echo JAVA_HOME=%JAVA_HOME%
echo ANDROID_HOME=%ANDROID_HOME%
echo.
echo Environment variables set for this session.
echo You can now run: flutter build apk --debug
echo.
