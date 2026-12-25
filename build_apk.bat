@echo off
call flutter pub get
call flutter build apk --release
pause
