@echo off
cd /d "%~dp0Hangbolt.API"
echo Starting Hangbolt API at http://localhost:4000/api/hangeszkozok
dotnet run --launch-profile http
if errorlevel 1 pause
