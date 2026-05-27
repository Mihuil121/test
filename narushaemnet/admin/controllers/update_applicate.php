<?php
session_start();
include("../../function/connect.php");
if(!isset($_SESSION['role']) || $_SESSION['role'] != "Администратор"){
    header("Location: /auth/");
    exit;
}
if(isset($_GET['action'])){
    switch ($_GET['action']) {
        case 'success':
            $sql = sprintf("UPDATE `application` SET `status`='%s' WHERE `application_id` = '%s'", 'Подтвержден', $_GET['id']);
            $connect -> query($sql);
            header("Location: /admin/");
            break;
        case 'cancel':
            $sql = sprintf("UPDATE `application` SET `status`='%s' WHERE `application_id` = '%s'", 'Отменен', $_GET['id']);
            $connect -> query($sql);
            header("Location: /admin/");
            break;
    }
}
?>
