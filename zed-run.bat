@echo off
set "f=%~1"
set "ext=%~x1"
set "dir=%~dp1"
set "name=%~n1"

if /i "%ext%"==".java" goto java
if /i "%ext%"==".py"   goto py
if /i "%ext%"==".c"    goto c
if /i "%ext%"==".cpp"  goto cpp
if /i "%ext%"==".js"   goto js
echo No runner for %ext% files
goto :eof

:java
if not exist "%TEMP%\zed-java" mkdir "%TEMP%\zed-java"
javac -sourcepath "%dir%." -cp "%TEMP%\zed-java" -d "%TEMP%\zed-java" "%f%" && java -cp "%TEMP%\zed-java" %name%
goto :eof

:py
python "%f%"
goto :eof

:c
gcc "%f%" -o "%TEMP%\%name%.exe" && "%TEMP%\%name%.exe"
goto :eof

:cpp
g++ "%f%" -o "%TEMP%\%name%.exe" && "%TEMP%\%name%.exe"
goto :eof

:js
node "%f%"
goto :eof