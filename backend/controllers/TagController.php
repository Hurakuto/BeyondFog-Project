<?php

namespace Controllers;

use Managers\TagManager;
use Models\Tag;
use Middleware\AuthMiddleware;

class TagController extends AbstractController {
    private $tagManager;

    public function __construct() {
        $this->tagManager = new TagManager();
    }

    public function getAll() {
        try {
            $tags = $this->tagManager->findAll();
            $tagArray = array_map(function($tag) {
                return $tag->toArray();
            }, $tags);

            return $this->json(['tags' => $tagArray], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => 'Erreur lors de la récupération des tags.'], 500);
        }
    }

    public function create() {
        $userId = AuthMiddleware::requireLogin();
        
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['name']) || empty(trim($data['name']))) {
            return $this->json(['error' => 'Le nom du tag est obligatoire.'], 400);
        }

        $tagName = trim($data['name']);
        
        // Check if tag already exists
        $existingTag = $this->tagManager->findByName($tagName);
        if ($existingTag) {
            return $this->json([
                'message' => 'Tag existant.',
                'tag' => $existingTag->toArray()
            ], 200);
        }

        $userManager = new \Managers\UserManager();
        $currentUser = $userManager->findById($userId);
        $authorEmail = $currentUser ? $currentUser->getEmail() : null;

        $tag = new Tag($tagName, null, null, $authorEmail);
        try {
            if ($this->tagManager->create($tag)) {
                $newTag = $this->tagManager->findByName($tagName);
                return $this->json([
                    'message' => 'Tag créé avec succès.',
                    'tag' => $newTag->toArray()
                ], 201);
            }
            return $this->json(['error' => 'Erreur lors de la création du tag.'], 500);
        } catch (\Exception $e) {
            return $this->json(['error' => 'Ce tag existe peut-être déjà.'], 500);
        }
    }
}
