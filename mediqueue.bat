@echo off
setlocal
set "ROOT=%~dp0"
if /i "%1"=="web" goto web
if /i "%1"=="java" goto java
goto help

:help
echo.
echo   MediQueue - available commands:
echo.
echo     mediqueue web     -^> start the web application and open it in the browser
echo     mediqueue java    -^> compile and run the Java console program
echo.
goto end

:web
cd /d "%ROOT%web"
echo ==============================================
echo   MediQueue is starting on http://localhost:8000
echo   Keep this window OPEN while using the app.
echo   To stop: press Ctrl+C
echo ==============================================
where python >nul 2>nul
if %errorlevel%==0 goto usepython
where py >nul 2>nul
if %errorlevel%==0 goto usepy
where jwebserver >nul 2>nul
if %errorlevel%==0 goto usejava
echo Python/Java server not found. Opening the page directly...
start "" index.html
goto end

:usepython
start "" cmd /c "ping -n 3 127.0.0.1 >nul & start http://localhost:8000"
python -m http.server 8000
goto end

:usepy
start "" cmd /c "ping -n 3 127.0.0.1 >nul & start http://localhost:8000"
py -m http.server 8000
goto end

:usejava
start "" cmd /c "ping -n 3 127.0.0.1 >nul & start http://localhost:8000"
jwebserver -p 8000
goto end

:java
cd /d "%ROOT%java"
where javac >nul 2>nul
if not %errorlevel%==0 (
  echo JDK not found. Please install JDK 17 or newer.
  goto end
)
javac HospitalQueue.java
if not %errorlevel%==0 goto end
java HospitalQueue
goto end

:end
endlocal
