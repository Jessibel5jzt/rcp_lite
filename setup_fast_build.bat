@echo off
echo ==========================================
echo 配置Flutter中国镜像源环境 (Android Studio版本)
echo ==========================================

echo 设置Flutter镜像源...
set FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
set PUB_HOSTED_URL=https://pub.flutter-io.cn

echo 设置Android Studio开发环境...
set JAVA_HOME=D:\AndroidStudio\jbr
set ANDROID_HOME=D:\Unity\Editor\2022.3.20f1c1\Editor\Data\PlaybackEngines\AndroidPlayer\SDK
set PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%ANDROID_HOME%\cmdline-tools\6.0\bin;%PATH%

echo.
echo ==========================================
echo 环境配置完成！
echo ==========================================
echo FLUTTER_STORAGE_BASE_URL=%FLUTTER_STORAGE_BASE_URL%
echo PUB_HOSTED_URL=%PUB_HOSTED_URL%
echo JAVA_HOME=%JAVA_HOME%
echo ANDROID_HOME=%ANDROID_HOME%
echo.
echo 现在可以执行以下命令：
echo   flutter clean
echo   flutter pub get
echo   flutter build apk --debug
echo ==========================================
