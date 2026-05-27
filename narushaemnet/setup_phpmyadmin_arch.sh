#!/bin/bash
# Установка phpMyAdmin + nginx + БД db_demo_2024 на Arch Linux
# Запуск: sudo ./setup_phpmyadmin_arch.sh

set -e

DB_PASS='123ghxcvbnm'
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
SQL_FILE="$PROJECT_DIR/!!!dump/db_demo_2024.sql"
DEPLOY="$PROJECT_DIR/deploy"
WEB_ROOT="/srv/http/narushaemnet"
PMA_ROOT="/usr/share/webapps/phpMyAdmin"
PMA_CONFIG="/usr/share/webapps/phpMyAdmin/config.inc.php"

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите: sudo $PROJECT_DIR/setup_phpmyadmin_arch.sh"
    exit 1
fi

echo "=== 1. Установка пакетов ==="
pacman -S --noconfirm --needed phpmyadmin nginx php-fpm mariadb

echo "=== 2. Каталоги ==="
mkdir -p /srv/http /etc/nginx/conf.d /tmp/phpmyadmin
chmod 1777 /tmp/phpmyadmin
mkdir -p /srv/http
rsync -a --delete "$PROJECT_DIR/" "$WEB_ROOT/" \
    --exclude '.git' --exclude '*.bak' --exclude 'tools'
chmod -R a+rX "$WEB_ROOT"
setfacl -R -m u:http:rx "$WEB_ROOT" 2>/dev/null || true

echo "=== 3. phpMyAdmin config ==="
cp "$DEPLOY/phpmyadmin.config.inc.php" "$PMA_CONFIG"
chown root:http "$PMA_CONFIG"
chmod 640 "$PMA_CONFIG"

echo "=== 4. nginx ==="
[ -f /etc/nginx/nginx.conf.bak.narushaemnet ] || \
    cp /etc/nginx/nginx.conf /etc/nginx/nginx.conf.bak.narushaemnet
cp "$DEPLOY/nginx.conf" /etc/nginx/nginx.conf
cp "$DEPLOY/nginx-phpmyadmin.conf" /etc/nginx/conf.d/phpmyadmin.conf
cp "$DEPLOY/nginx-narushaemnet.conf" /etc/nginx/conf.d/narushaemnet.conf

nginx -t

echo "=== 5. MariaDB: пароль root и импорт БД ==="
systemctl enable --now mariadb php-fpm nginx

mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_PASS}'; FLUSH PRIVILEGES;" 2>/dev/null || true
mariadb -u root -p"${DB_PASS}" < "$SQL_FILE"

echo "=== 6. PHP: mysqli (если нужно) ==="
grep -q '^extension=mysqli' /etc/php/php.ini 2>/dev/null || \
    sed -i 's/;extension=mysqli/extension=mysqli/' /etc/php/php.ini 2>/dev/null || true

echo "=== 7. Перезапуск служб ==="
systemctl restart php-fpm nginx mariadb

echo ""
echo "=============================================="
echo "  Готово!"
echo "=============================================="
echo "  Сайт:        http://localhost/"
echo "  phpMyAdmin:  http://localhost:8080/"
echo ""
echo "  Вход в phpMyAdmin / MariaDB:"
echo "    Пользователь: root"
echo "    Пароль:       ${DB_PASS}"
echo ""
echo "  База в списке слева: db_demo_2024"
echo "  Админ сайта: copp / password"
echo "=============================================="
