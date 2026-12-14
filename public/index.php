<?php
require __DIR__ . '/../vendor/autoload.php';

Flight::route('GET /', function () {
    echo 'Coopérative de livraison';
});

Flight::start();
?>