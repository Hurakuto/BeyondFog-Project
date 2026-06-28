<?php

// Active le rapport de tous les types d'erreurs PHP
error_reporting(E_ALL);

// Force l'affichage des erreurs à l'écran
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);

// Charger le bootstrap (Auto-loader, Env, Headers)
require_once __DIR__ . '/backend/bootstrap.php';

// Initialiser le router
$router = new Router();

// Enregistrer les routes
Routes\Web::register($router);
Routes\API::register($router);

// Dispatcher
$router->dispatch();
