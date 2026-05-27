#!/bin/bash
# Продолжить установку после fix_nginx (шаги 5–7)
# Запуск: sudo ./finish_setup.sh

set -e
DB_PASS='123ghxcvbnm'
DIR="$(cd "$(dirname "$0")" && pwd)"
SQL_FILE="$DIR/!!!dump/db_demo_2024.sql"

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите: sudo $DIR/finish_setup.sh"
    exit 1
fi

echo "=== MariaDB ==="
systemctl enable --now mariadb php-fpm nginx
mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_PASS}'; FLUSH PRIVILEGES;" 2>/dev/null || true
mariadb -u root -p"${DB_PASS}" < "$SQL_FILE"

echo "=== Проверка ==="
mariadb -u root -p"${DB_PASS}" -e "SHOW DATABASES LIKE 'db_demo_2024'; USE db_demo_2024; SHOW TABLES;"

systemctl restart php-fpm nginx mariadb

echo ""
echo "Готово!"
echo "  phpMyAdmin: http://localhost:8080/  (root / ${DB_PASS})"
echo "  Сайт:       http://localhost/"
