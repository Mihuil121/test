#!/bin/bash
# Быстрое исправление nginx после ошибки setup_phpmyadmin_arch.sh
# Запуск: sudo ./fix_nginx.sh

set -e
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите: sudo $DIR/fix_nginx.sh"
    exit 1
fi

[ -f /etc/nginx/nginx.conf ] && \
    cp /etc/nginx/nginx.conf "/etc/nginx/nginx.conf.broken.$(date +%s)"

cp "$DIR/deploy/nginx.conf" /etc/nginx/nginx.conf
cp "$DIR/deploy/nginx-phpmyadmin.conf" /etc/nginx/conf.d/phpmyadmin.conf
cp "$DIR/deploy/nginx-narushaemnet.conf" /etc/nginx/conf.d/narushaemnet.conf

echo "=== Доступ nginx к файлам ==="
# Symlink в /srv/http → ~/Документы: nginx (http) должен проходить /home/USER
chmod o+x "/home/$(logname 2>/dev/null || echo "${SUDO_USER:-$USER}")" 2>/dev/null || true
if [ -d /srv/http/narushaemnet ] && [ ! -L /srv/http/narushaemnet ]; then
    :
elif [ -L /srv/http/narushaemnet ]; then
    echo "Используется symlink (доступ через chmod o+x на /home)"
else
    mkdir -p /srv/http
    rsync -a --delete "$DIR/" /srv/http/narushaemnet/ \
        --exclude '.git' --exclude '*.bak' --exclude 'tools'
    chmod -R a+rX /srv/http/narushaemnet
    setfacl -R -m u:http:rx /srv/http/narushaemnet 2>/dev/null || true
fi

nginx -t
systemctl restart nginx php-fpm

echo ""
echo "nginx исправлен."
echo "  Сайт:       http://localhost/"
echo "  phpMyAdmin: http://localhost:8080/"
