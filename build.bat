@echo off
set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" (
  set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe
)
if not exist "%CSC%" (
  echo .NET Framework csc.exe not found!
  pause
  exit /b 1
)
"%CSC%" /nologo /target:winexe /optimize+ /win32icon:"%~dp0app.ico" /out:"%~dp0VH Engineering.exe" /r:System.Windows.Forms.dll "%~dp0AppHost.cs"
if %ERRORLEVEL% EQU 0 (
  echo Build succeeded: VH Engineering.exe
) else (
  echo Build failed!
)
pause
