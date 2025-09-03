# Flutter中国镜像源和Android开发环境配置
$env:FLUTTER_STORAGE_BASE_URL = "https://storage.flutter-io.cn"
$env:PUB_HOSTED_URL = "https://pub.flutter-io.cn"
$env:JAVA_HOME = "D:\Unity\Editor\2022.3.20f1c1\Editor\Data\PlaybackEngines\AndroidPlayer\OpenJDK"
$env:ANDROID_HOME = "D:\Unity\Editor\2022.3.20f1c1\Editor\Data\PlaybackEngines\AndroidPlayer\SDK"
$env:PATH += ";$env:JAVA_HOME\bin;$env:ANDROID_HOME\platform-tools;$env:ANDROID_HOME\cmdline-tools\6.0\bin"

Write-Host "Flutter开发环境已配置:" -ForegroundColor Green
Write-Host "JAVA_HOME: $env:JAVA_HOME" -ForegroundColor Yellow
Write-Host "ANDROID_HOME: $env:ANDROID_HOME" -ForegroundColor Yellow
Write-Host "Flutter镜像源: $env:FLUTTER_STORAGE_BASE_URL" -ForegroundColor Yellow
