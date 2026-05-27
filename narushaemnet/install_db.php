<?php
/**
 * Однократная установка БД через браузер.
 * Откройте: http://localhost/narushaemnet/install_db.php
 * После успеха удалите этот файл.
 */
$host = 'localhost';
$user = 'root';
$pass = '123ghxcvbnm';
$db   = 'db_demo_2024';
$sqlFile = __DIR__ . '/!!!dump/db_demo_2024.sql';

header('Content-Type: text/html; charset=utf-8');
echo '<pre style="font-family:monospace;padding:20px">';

if (!file_exists($sqlFile)) {
    die("Файл не найден: $sqlFile\n");
}

$mysqli = @new mysqli($host, $user, $pass);
if ($mysqli->connect_error) {
    die(
        "Ошибка подключения: {$mysqli->connect_error}\n\n" .
        "На Arch выполните в терминале:\n" .
        "  cd " . __DIR__ . "\n" .
        "  sudo ./setup_db.sh\n"
    );
}

$sql = file_get_contents($sqlFile);
if ($mysqli->multi_query($sql)) {
    do {
        if ($result = $mysqli->store_result()) {
            $result->free();
        }
    } while ($mysqli->more_results() && $mysqli->next_result());
}

if ($mysqli->error) {
    die("Ошибка SQL: {$mysqli->error}\n");
}

$mysqli->select_db($db);
$r = $mysqli->query("SELECT login, role FROM user");
echo "База db_demo_2024 установлена.\n\nПользователи:\n";
while ($row = $r->fetch_assoc()) {
    echo "  - {$row['login']} ({$row['role']})\n";
}
echo "\nАдмин: copp / password\nУдалите install_db.php после установки.\n";
echo '</pre>';
