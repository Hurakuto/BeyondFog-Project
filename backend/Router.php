<?php

class Router
{
    private $routes = [];

    public function post($path, $controller)
    {
        $this->addRoute('POST', $path, $controller);
    }

    public function get($path, $controller)
    {
        $this->addRoute('GET', $path, $controller);
    }

    public function put($path, $controller)
    {
        $this->addRoute('PUT', $path, $controller);
    }

    public function delete($path, $controller)
    {
        $this->addRoute('DELETE', $path, $controller);
    }

    private function addRoute($method, $path, $controller)
    {
        $this->routes[] = [
            'method' => $method,
            'path' => $path,
            'controller' => $controller
        ];
    }

    public function dispatch()
    {
        $method = $_SERVER['REQUEST_METHOD'];
        $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
        
        // Gérer le dossier de base (ex: /BeyondFog/)
        $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
        if (strpos($path, $basePath) === 0) {
            $path = substr($path, strlen($basePath));
        }

        // Nettoie le chemin
        $path = preg_replace('#/+#', '/', $path);
        if (strlen($path) > 1) {
            $path = rtrim($path, '/');
        }
        if (empty($path)) $path = '/';

        foreach ($this->routes as $route) {
            if ($route['method'] === $method && $this->matchPath($route['path'], $path, $matches)) {
                return $this->executeRoute($route['controller'], $matches);
            }
        }

        http_response_code(404);
        if (strpos($path, '/api/') === 0) {
            header('Content-Type: application/json; charset=utf-8');
            echo json_encode(['error' => 'Route not found']);
        } else {
            $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
            include ROOT_PATH . '/frontend/pages/404.phtml';
        }
    }

    private function matchPath($pattern, $path, &$matches = [])
    {
        $pattern = preg_replace('#\{([a-zA-Z_][a-zA-Z0-9_]*)\}#', '(?P<$1>[^/]+)', $pattern);
        $pattern = '#^' . $pattern . '$#';

        return (bool) preg_match($pattern, $path, $matches);
    }

    private function executeRoute($controller, $params)
    {
        [$controllerName, $method] = explode('@', $controller);
        $controllerClass = 'Controllers\\' . $controllerName;

        if (!class_exists($controllerClass)) {
            http_response_code(500);
            return json_encode(['error' => 'Controller not found']);
        }

        $instance = new $controllerClass();
        if (!method_exists($instance, $method)) {
            http_response_code(500);
            return json_encode(['error' => 'Method not found']);
        }

        return call_user_func_array([$instance, $method], [$params]);
    }
}
