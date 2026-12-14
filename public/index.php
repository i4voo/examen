<?php

// Afficher les erreurs PHP
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require_once __DIR__ . '/../vendor/autoload.php';

require_once __DIR__ . '/../app/config/connexionDB.php';

// Configuration des vues
Flight::set('flight.views.path', __DIR__ . '/../app/Views');

// Route de test MySQL
Flight::route('/test-db', function () {

    $db = dbconnect();

    echo "Connexion MySQL réussie !";

});

// Route d'accueil
/*Flight::route('/', function () {
    echo "Flight fonctionne ";
});*/

// Démarrer Flight
Flight::start();
