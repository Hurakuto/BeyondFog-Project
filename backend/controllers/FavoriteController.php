<?php

namespace Controllers;

use Managers\FavoriteManager;
use Models\Favorite;
use Middleware\AuthMiddleware;

class FavoriteController extends AbstractController {
    private $favoriteManager;

    public function __construct() {
        $this->favoriteManager = new FavoriteManager();
    }

    public function checkStatus($params) {
        $userId = session_status() === PHP_SESSION_NONE ? null : ($_SESSION['user_id'] ?? null);
        
        if (!$userId) {
            return $this->json(['isFavorite' => false], 200);
        }

        $buildId = (int)$params['build_id'];
        $isFavorite = $this->favoriteManager->isFavorite($userId, $buildId);

        return $this->json(['isFavorite' => $isFavorite], 200);
    }

    public function toggle($params) {
        $userId = AuthMiddleware::requireLogin();
        $buildId = (int)$params['build_id'];

        try {
            if ($this->favoriteManager->isFavorite($userId, $buildId)) {
                $this->favoriteManager->delete($userId, $buildId);
                return $this->json(['message' => 'Retiré des favoris', 'isFavorite' => false], 200);
            } else {
                $fav = new Favorite($userId, $buildId, new \DateTime());
                $this->favoriteManager->create($fav);
                return $this->json(['message' => 'Ajouté aux favoris', 'isFavorite' => true], 201);
            }
        } catch (\Exception $e) {
            return $this->json(['error' => 'Erreur lors de la modification des favoris.'], 500);
        }
    }
}
