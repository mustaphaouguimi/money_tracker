<?php
$host = '127.0.0.1';
$port = 3306; 
$db='money_tracker';
$user = 'dev';
$pass = 'dev_secret_123';

$conn=new mysqli ($host,$user,$pass,$db);
if($conn) {
    echo 'connected';
}