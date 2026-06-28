<?php

namespace Controllers;

use Utils\UrlHelper;

abstract class AbstractController
{
    private $urlHelper;

    public function __construct(){
        $this->urlHelper = new UrlHelper();
    }

    /**
     * Rendre une page HTML
     */
    protected function render(string $viewTemplateName, array $data = []): void
    {
        extract($data, EXTR_SKIP);
        $path = ROOT_PATH . '/frontend/pages/' . $viewTemplateName . '.phtml';
        
        if (file_exists($path)) {
            header('Content-Type: text/html');
            include $path;
        } else {
            $this->json(['error' => "La vue '$viewTemplateName' n'existe pas."], 404);
        }
    }

    /**
     * Envoyer une réponse JSON
     */
    protected function json(array $data, int $status = 200): void
    {
        http_response_code($status);

        header('Content-Type: application/json; charset=utf-8');

        echo json_encode($data);

        exit;
    }

    protected function redirect(string $url, int $status = 302): void
    {
        $cleanUrl = $this->urlHelper->removeTrailingSlash($url);
        header('Location: ' . $cleanUrl, true, $status);
        exit;
    }
}
