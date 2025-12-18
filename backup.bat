@echo off
set SOURCE=data
set DEST=backups

echo Starting backup...

if not exist %DEST% (
    mkdir %DEST%
)

xcopy %SOURCE% %DEST%\backup_%DATE:/=-% /E /I /Y

echo Backup completed successfully
