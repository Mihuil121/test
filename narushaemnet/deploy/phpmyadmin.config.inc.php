<?php
/**
 * Конфиг phpMyAdmin для Arch Linux + MariaDB
 * Копируется в /usr/share/webapps/phpMyAdmin/config.inc.php
 */
declare(strict_types=1);

$cfg['blowfish_secret'] = 'NarushaemNetDE2024blowfish!!!!!!'; /* 32 символа */

$i = 0;
$i++;
$cfg['Servers'][$i]['auth_type'] = 'cookie';
$cfg['Servers'][$i]['host'] = 'localhost';
$cfg['Servers'][$i]['connect_type'] = 'tcp';
$cfg['Servers'][$i]['compress'] = false;
$cfg['Servers'][$i]['AllowNoPassword'] = false;
$cfg['Servers'][$i]['extension'] = 'mysqli';

$cfg['UploadDir'] = '';
$cfg['SaveDir'] = '';
$cfg['TempDir'] = '/tmp/phpmyadmin';
$cfg['DefaultLang'] = 'ru';
$cfg['ServerDefault'] = 1;
