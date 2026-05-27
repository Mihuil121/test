<?php
$connect = new mysqli("localhost", "root", "123ghxcvbnm", "db_demo_2024");
if($connect->connect_error){
    echo "Ошибка подключения к базе данных";
}
?>
