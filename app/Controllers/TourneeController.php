<?php

namespace App\Controllers;

use Flight;

class TourneeController
{
    public function showForm(): void
    {
        Flight::render('form');
    }
}