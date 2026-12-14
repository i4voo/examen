<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

try {
    require_once __DIR__ . '/../vendor/autoload.php';
    Flight::set('flight.views.path', __DIR__ . '/../app/Views');

    Flight::route('GET /', function () {
        Flight::render('form');
    });

<<<<<<< HEAD
// Configuration des vues
Flight::set('flight.views.path', __DIR__ . '/../app/Views');

// Route de test MySQL
Flight::route('/test-db', function () {

    $db = dbconnect();

    echo "Connexion MySQL réussie !";

});

// Route d'accueil
Flight::route('/', function () {
    echo "Flight fonctionne ";
});

// Démarrer Flight
Flight::start();
=======
    Flight::start();
} catch (Throwable $e) {
    echo "<pre>";
    echo "Message : " . $e->getMessage() . "\n";
    echo "Fichier : " . $e->getFile() . " (ligne " . $e->getLine() . ")\n";
    echo $e->getTraceAsString();
    echo "</pre>";
}
>>>>>>> d157e64 (form date debut)
