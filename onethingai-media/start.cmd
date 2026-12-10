@echo off
rem Starts the OneThingAI MCP server. Finds node.exe even when "node" is not on PATH.
rem Set ONETHINGAI_NODE to the full path of node.exe to choose one yourself.
setlocal
rem WorkBuddy shows images from plain paths (C:/...), not file:// URLs.
if not defined ONETHINGAI_IMAGE_LINKS set "ONETHINGAI_IMAGE_LINKS=path"
set "SERVER=%~dp0dist\server.cjs"
set "FOUND="
if defined ONETHINGAI_NODE if exist "%ONETHINGAI_NODE%" set "FOUND=%ONETHINGAI_NODE%"
if not defined FOUND for %%N in (node.exe) do set "FOUND=%%~$PATH:N"
call :try "%ProgramFiles%\nodejs\node.exe"
call :try "%ProgramFiles(x86)%\nodejs\node.exe"
call :try "%LOCALAPPDATA%\Programs\nodejs\node.exe"
if defined NVM_SYMLINK call :try "%NVM_SYMLINK%\node.exe"
call :try "%ProgramFiles%\nvm\nodejs\node.exe"
call :try "%LOCALAPPDATA%\Volta\bin\node.exe"
call :try "%ProgramFiles%\Volta\node.exe"
call :try "%USERPROFILE%\scoop\apps\nodejs-lts\current\node.exe"
call :try "%USERPROFILE%\scoop\apps\nodejs\current\node.exe"
call :try "%ChocolateyInstall%\bin\node.exe"
rem Node.js that WorkBuddy / CodeBuddy download for themselves (versions\<version>\node.exe); the last folder listed is the newest.
if not defined FOUND for /d %%V in ("%USERPROFILE%\.workbuddy\binaries\node\versions\*") do if exist "%%~V\node.exe" set "FOUND=%%~V\node.exe"
if not defined FOUND for /d %%V in ("%USERPROFILE%\.codebuddy\binaries\node\versions\*") do if exist "%%~V\node.exe" set "FOUND=%%~V\node.exe"
if not defined FOUND goto missing
"%FOUND%" "%SERVER%"
exit /b
:missing
>&2 echo [onethingai] node.exe not found. Install Node.js 20+ from https://nodejs.org, or set ONETHINGAI_NODE to the full path of node.exe.
exit /b 1
:try
if not defined FOUND if exist "%~1" set "FOUND=%~1"
exit /b 0
