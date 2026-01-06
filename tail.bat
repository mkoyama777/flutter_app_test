@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Get-Content -Path src\storage\logs\laravel.log -Wait -Tail 0 -Encoding UTF8"
