@echo off

:: Ask for admin.
if not "%1"=="am_admin" (powershell start -verb runas '%0' am_admin & exit /b)

echo Removing Sleep mode...

powercfg /x -hibernate-timeout-ac 0
powercfg /x -hibernate-timeout-dc 0
powercfg /x -disk-timeout-ac 0
powercfg /x -disk-timeout-dc 0
powercfg /x -monitor-timeout-ac 0
powercfg /x -monitor-timeout-dc 0
Powercfg /x -standby-timeout-ac 0
powercfg /x -standby-timeout-dc 0

echo Done!

Pause