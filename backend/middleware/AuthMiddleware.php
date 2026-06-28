<?php

namespace Middleware;

class AuthMiddleware
{
    /**
     * Check if the user is logged in.
     * If not logged in, returns a 401 JSON response for API requests,
     * or redirects to /login for web page views.
     */
    public static function requireLogin()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        if (!isset($_SESSION['user_id'])) {

            http_response_code(401);

            $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
            if (strpos($path, '/api/') !== false) {
                header('Content-Type: application/json');
                echo json_encode([
                    'error' => 'User not logged in.'
                ]);
            } else {
                $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
                header("Location: " . $basePath . "/login");
            }

            exit;
        }

        return $_SESSION['user_id'];
    }
}