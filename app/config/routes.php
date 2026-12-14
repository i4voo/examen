<?php
use App\Controllers\TourneeController;

// Publiques
Flight::route('GET /', [TourneeController::class, 'showForm']);
