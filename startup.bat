@echo off
REM Check if the Docker image already exists
docker image inspect my-app >nul 2>&1

if %ERRORLEVEL% equ 0 (
    echo Docker image 'my-app' already exists. Skipping build step.
) else (
    echo Docker image 'my-app' not found. Building the image...
    docker build -t my-app .
    if %ERRORLEVEL% neq 0 (
        echo Docker build failed. Exiting...
        exit /b %ERRORLEVEL%
    )
)

REM Check if the container is already running
docker ps -q --filter "name=my-app-container" >nul 2>&1

if %ERRORLEVEL% equ 0 (
    echo Container 'my-app-container' is already running.
    goto OpenBrowser
)

REM Check if the container exists but is stopped
docker ps -a -q --filter "name=my-app-container" >nul 2>&1

if %ERRORLEVEL% equ 0 (
    echo Starting existing container 'my-app-container'...
    docker start my-app-container
) else (
    echo Running a new container 'my-app-container'...
    docker run -d -p 3000:3000 --name my-app-container my-app
)

:OpenBrowser
REM Open the application in the browser
start http://localhost:3000

echo Application is running. Press any key to exit.
pause
