@echo off
REM Sends scheduled SMS campaigns. Keep this window open (or run `php artisan schedule:run` from cron every minute on a server).
cd /d "%~dp0"
php artisan schedule:work
