#!/bin/bash
# Разрешить nginx читать сайт через symlink из /srv/http
# Запуск без sudo: ./open_for_nginx.sh
chmod o+x "$HOME"
echo "Готово. Обновите http://localhost/ (Ctrl+F5)"
