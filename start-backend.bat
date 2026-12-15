@echo off
setlocal
echo ======================================================================
echo Starting BUYOra Spring Boot Backend (Port 8080)...
echo ======================================================================
if defined JAVA_HOME (
    set "JAVA_EXE=%JAVA_HOME%\bin\java.exe"
    if not exist "%JAVA_EXE%" (
        echo JAVA_HOME does not and point to a valid JDK: "%JAVA_HOME%"
        exit /b 1
    )
) else (
    set "JAVA_EXE=java" 
    where java >nul 2>nul
    if errorlevel 1 (
        
        echo Java was not found. Install JDK 25 and set JAVA_HOME or add java to PATH.
        exit /b 1
    )
)
"%JAVA_EXE%" -jar "%~dp0backend\target\buyora-backend-1.0.0.jar"
if errorlevel 1 exit /b %errorlevel%
pause
