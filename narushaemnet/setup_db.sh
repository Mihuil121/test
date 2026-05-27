#!/bin/bash
# Установка БД db_demo_2024 для Arch Linux (MariaDB + phpMyAdmin)
# Запуск: sudo ./setup_db.sh

set -e
DB_PASS='123ghxcvbnm'
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SQL_FILE="$SCRIPT_DIR/!!!dump/db_demo_2024.sql"

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите с sudo: sudo $SCRIPT_DIR/setup_db.sh"
    exit 1
fi

echo "=== Настройка пароля root MariaDB ==="
mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_PASS}'; FLUSH PRIVILEGES;" 2>/dev/null \
    || mariadb -e "SET PASSWORD FOR 'root'@'localhost' = PASSWORD('${DB_PASS}'); FLUSH PRIVILEGES;" 2>/dev/null \
    || true

echo "=== Импорт $SQL_FILE ==="
mariadb -u root -p"${DB_PASS}" < "$SQL_FILE"

echo "=== Проверка ==="
mariadb -u root -p"${DB_PASS}" -e "USE db_demo_2024; SELECT login, role FROM user; SELECT application_id, status FROM application;"

echo ""
echo "Готово! Вход на сайте:"
echo "  Админ:  copp / password"
echo "  Тест:   ivanov / user123"
