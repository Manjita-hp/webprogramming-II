@echo off

call mvn clean package -DskipTests
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

copy /Y "target\SpringMvcHelloWorld.war" "C:\Users\ACER\OneDrive\Documents\SpringMvcHelloWorld 1\apache-tomcat-10.1.52\webapps\SpringMvcHelloWorld.war"

