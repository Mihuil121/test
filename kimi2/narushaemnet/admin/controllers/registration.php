<?php
session_start();
include('../../function/connect.php');

// Проверка совпадения паролей
if($_POST['password'] !== $_POST['password-repeat']){
    header("Location: /register/index.php?message=Пароли не совпадают");
    exit;
}

$sql = sprintf("INSERT INTO `user`(`user_id`, `surname`, `name`, `patronymic`, `login`, `email`, `phone`, `password`, `role`) VALUES (NULL,'%s','%s','%s','%s','%s','%s','%s','Пользователь')",
$_POST['surname'],
$_POST['name'],
$_POST['patronymic'],
$_POST['login'],
$_POST['email'],
$_POST['phone'],
$_POST['password']
);
if(!$connect -> query($sql)){
    echo "Ошибка добавления данных";
}
$_SESSION['login'] = $_POST['login'];
$_SESSION['role'] = "Пользователь";
header("Location: /profile/");
exit;
?>
