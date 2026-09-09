@echo off
cd /d "%~dp0"

:: Запускаем сервер в новом окне командной строки
start cmd /k "call .\venv\Scripts\activate && python manage.py runserver"

:: Даём серверу время на старт (2 секунды)
timeout /t 2 >nul

:: Открываем браузер по адресу
start http://127.0.0.1:8000/