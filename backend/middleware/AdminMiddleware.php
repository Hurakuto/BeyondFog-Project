<?php
namespace Middleware;

class AdminMiddleware
{
    public static function requireAdmin(): int
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        if (!isset($_SESSION['user_id']) || !isset($_SESSION['role'])) {
            self::abort('Unauthorized. Login required.', 403);
        }

        if ($_SESSION['role'] !== 'admin') {
            self::abort('Access restricted to administrators.', 403);
        }

        return $_SESSION['user_id'];
    }

    private static function abort(string $message, int $status): never
    {
        http_response_code($status);
        $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
        if (strpos($path, '/api/') === 0) {
            header('Content-Type: application/json; charset=utf-8');
            echo json_encode(['error' => $message]);
        } else {
            $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
            include ROOT_PATH . '/frontend/pages/404.phtml';
        }
        exit;
    }
}