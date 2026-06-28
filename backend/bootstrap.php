<?php

define('ROOT_PATH', dirname(__DIR__));
define('BACKEND_PATH', ROOT_PATH . '/backend');

if (session_status() === PHP_SESSION_NONE) {

    session_set_cookie_params([
        'lifetime' => 0,
        'path' => '/',
        'domain' => '',
        'secure' => false,
        'httponly' => true,
        'samesite' => 'Lax'
    ]);

    session_start();
}

spl_autoload_register(function ($class) {

    if (empty($class)) {
        return;
    }

    $parts = explode('\\', $class);
    $className = end($parts);

    $searchPaths = [
        BACKEND_PATH . '/',
        BACKEND_PATH . '/controllers/',
        BACKEND_PATH . '/models/',
        BACKEND_PATH . '/services/',
        BACKEND_PATH . '/utils/',
        BACKEND_PATH . '/config/',
        BACKEND_PATH . '/managers/',
        BACKEND_PATH . '/middleware/',
        BACKEND_PATH . '/routes/',
    ];

    foreach ($searchPaths as $base) {

        $filePath = $base . $className . '.php';

        if (file_exists($filePath)) {
            require_once $filePath;
            return;
        }
    }
});

$envFile = ROOT_PATH . '/.env';

if (file_exists($envFile)) {

    $lines = file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);

    foreach ($lines as $line) {

        if (str_starts_with(trim($line), '#')) {
            continue;
        }

        if (!str_contains($line, '=')) {
            continue;
        }

        [$key, $value] = explode('=', $line, 2);

        $key = trim($key);
        $value = trim($value);

        putenv("$key=$value");
        $_ENV[$key] = $value;
    }
}

$allowedOrigin = getenv('APP_URL') ?: 'http://localhost';

header('Access-Control-Allow-Origin: ' . $allowedOrigin);
header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {

    http_response_code(200);
    exit();
}

$appEnv = getenv('APP_ENV') ?: 'development';

if ($appEnv === 'development') {

    ini_set('display_errors', 1);
    ini_set('display_startup_errors', 1);

    error_reporting(E_ALL);

} else {

    ini_set('display_errors', 0);

    error_reporting(0);
}