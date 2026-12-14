<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

try {
    require_once __DIR__ . '/../vendor/autoload.php';
    require_once __DIR__ . '/../app/config/connexionDB.php';

    $viewsPath = realpath(__DIR__ . '/../app/Views') ?: (__DIR__ . '/../app/Views');
    Flight::set('flight.views.path', $viewsPath);

    Flight::route('GET /test-db', function () {
        $db = dbconnect();
        echo "Connexion MySQL réussie !";
    });

    Flight::route('GET /', function () {
        Flight::render('form');
    });

    Flight::start();
} catch (Throwable $e) {
    echo "<pre>";
    echo "Message : " . $e->getMessage() . "\n";
    echo "Fichier : " . $e->getFile() . " (ligne " . $e->getLine() . ")\n";
    echo $e->getTraceAsString();
    echo "</pre>";
}