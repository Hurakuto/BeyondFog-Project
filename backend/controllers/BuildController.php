<?php

namespace Controllers;

use Services\BuildService;
use Middleware\AuthMiddleware;
use Models\Build;
use Managers\BuildManager;
use Managers\CharacterManager;
use Managers\TeamManager;
use Managers\BuildPerkManager;
use Managers\PerkManager;
use Managers\ItemManager;
use Managers\AddonManager;
use DateTime;
use Exception;

class BuildController extends AbstractController
{
    private $buildManager;
    private $buildService;

    public function __construct()
    {
        $this->buildManager = new BuildManager();
        $this->buildService = new BuildService();
    }

    public function create()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        // Validation des données
        if (!isset($data['title']) || !isset($data['build_type']) || empty($data['perkIds'])) {
            return $this->json(['error' => 'Titre, type de build et au moins un perk sont obligatoires.'], 400);
        }
        if (!in_array($data['build_type'], ['survivor', 'killer'])) {
            return $this->json(['error' => 'Type de build invalide.'], 400);
        }
        $perkIds = $data['perkIds'] ?? [];
        if (count($perkIds) < 1 || count($perkIds) > 4) {
            return $this->json(['error' => 'Un build doit contenir entre 1 et 4 perks.'], 400);
        }

        $visibility = $data['visibility'] ?? 'private';
        if (!in_array($visibility, ['public', 'private', 'team'])) {
            $visibility = 'private';
        }

        try {
            $build = new Build(
                $userId,
                $data['teamId'] ?? null,
                $data['title'],
                $data['description'] ?? null,
                $visibility,
                $data['build_type'],
                $data['characterId'] ?? null,
                $data['itemId'] ?? null,
                $data['offeringId'] ?? null,
                new DateTime(),
                new DateTime(),
                null
            );

            $addonIds = $data['addonIds'] ?? [];
            $tagIds = $data['tagIds'] ?? [];

            // Création du build et récupération de l'ID
            if ($this->buildService->create($build, $addonIds, $perkIds, $tagIds)) {
                $buildId = $this->buildManager->getLastInsertId();
                $createdBuild = $this->buildManager->findById($buildId);

                if (!$createdBuild) {
                    return $this->json([
                        'message' => 'Build créé avec succès.',
                        'build' => ['id' => $buildId]
                    ], 201);
                }

                return $this->json([
                    'message' => 'Build créé avec succès.',
                    'build' => $createdBuild->toArray()
                ], 201);
            }

            return $this->json(['error' => 'Erreur lors de la création du build.'], 500);
        } catch (Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    public function getBuild($params)
    {
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID du build manquant.'], 400);
        }

        $buildId = (int)$params['id'];
        $build = $this->buildManager->findById($buildId);

        if (!$build) {
            return $this->json(['error' => 'Build non trouvé.'], 404);
        }

        // Si le build est privé, seul le propriétaire ou un admin peut le voir
        if ($build->getVisibility() === 'private') {
            $userId = session_status() === PHP_SESSION_NONE ? null : $_SESSION['user_id'] ?? null;
            if ($userId !== $build->getUser_id() && ($_SESSION['role'] ?? null) !== 'admin') {
                return $this->json(['error' => 'Accès refusé.'], 403);
            }
        }

        $buildArray = $build->toArray();

        // Charger le créateur
        $userManager = new \Managers\UserManager();
        $user = $userManager->findById($build->getUser_id());
        if ($user) {
            $buildArray['creator'] = $user->getUsername();
        } else {
            $buildArray['creator'] = 'Inconnu';
        }

        // Charger le personnage
        if ($build->getCharacter_id()) {
            $characterManager = new CharacterManager();
            $char = $characterManager->findById($build->getCharacter_id());
            if ($char) {
                $buildArray['character'] = $char->getName();
            }
        }

        // Charger la team
        if ($build->getTeam_id()) {
            $teamManager = new TeamManager();
            $team = $teamManager->findById($build->getTeam_id());
            if ($team) {
                $buildArray['team_name'] = $team->getName();
            }
        }

        // Charger les perks
        $buildPerkManager = new BuildPerkManager();
        $buildPerks = $buildPerkManager->findByBuildId($buildId);
        if ($buildPerks) {
            $perks = [];
            $perkManager = new PerkManager();
            foreach ($buildPerks as $buildPerk) {
                $perk = $perkManager->findById($buildPerk->getPerk_id());
                if ($perk) {
                    $perks[] = [
                        'id' => $perk->getId(),
                        'name' => $perk->getName(),
                        'icon' => $perk->getIcon()
                    ];
                }
            }
            $buildArray['perks'] = $perks;
        }

        // Charger l'item
        if ($build->getItem_id() !== null) {
            $itemManager = new \Managers\ItemManager();
            $item = $itemManager->findById($build->getItem_id());
            if ($item) {
                $buildArray['item'] = [
                    'id' => $item->getId(),
                    'name' => $item->getName(),
                    'icon' => $item->getIcon(),
                    'item_type_id' => ($build->getBuild_type() === 'survivor' ? $item->getItem_type_id() : null)
                ];
            }
        }

        // Charger l'offrande
        if ($build->getOffering_id() !== null) {
            $offeringManager = new \Managers\OfferingManager();
            $offering = $offeringManager->findById($build->getOffering_id());
            if ($offering) {
                $buildArray['offering'] = [
                    'id' => $offering->getId(),
                    'name' => $offering->getName(),
                    'icon' => $offering->getIcon()
                ];
            }
        }

        // Charger les addons
        $buildAddonManager = new \Managers\BuildAddonManager();
        $buildAddons = $buildAddonManager->findByBuildId($buildId);
        if ($buildAddons) {
            $addons = [];
            $addonManager = new \Managers\AddonManager();
            foreach ($buildAddons as $buildAddon) {
                $addon = $addonManager->findById($buildAddon->getAddon_id());
                if ($addon) {
                    $addons[] = [
                        'id' => $addon->getId(),
                        'name' => $addon->getName(),
                        'icon' => $addon->getIcon()
                    ];
                }
            }
            $buildArray['addons'] = $addons;
        }

        // Charger les tags
        $buildTagManager = new \Managers\BuildTagManager();
        $tags = $buildTagManager->findTagsByBuildId($buildId);
        if ($tags) {
            $buildArray['tags'] = array_map(function($tag) {
                return $tag->toArray();
            }, $tags);
        } else {
            $buildArray['tags'] = [];
        }

        return $this->json(['build' => $buildArray], 200);
    }

    public function getUserBuilds()
    {
        $userId = AuthMiddleware::requireLogin();
        
        $page = isset($_GET['page']) ? max(1, (int)$_GET['page']) : 1;
        $limit = isset($_GET['limit']) ? max(1, min(24, (int)$_GET['limit'])) : 6;
        $search = isset($_GET['search']) && $_GET['search'] !== '' ? trim($_GET['search']) : null;
        $type = isset($_GET['type']) && $_GET['type'] !== '' ? trim($_GET['type']) : null;

        $builds = $this->buildManager->getPaginatedUserBuilds($userId, $page, $limit, $search, $type);
        $total = $this->buildManager->countUserBuilds($userId, $search, $type);
        $totalPages = (int)ceil($total / $limit);

        return $this->json([
            'page' => $page,
            'limit' => $limit,
            'total' => $total,
            'total_pages' => $totalPages,
            'data' => array_map(fn($build) => $build->toArray(), $builds)
        ]);
    }

    public function getPublicBuilds()
    {
        $page = isset($_GET['page']) ? max(1, (int)$_GET['page']) : 1;
        $limit = isset($_GET['limit']) ? max(1, min(24, (int)$_GET['limit'])) : 6;
        $search = isset($_GET['search']) && $_GET['search'] !== '' ? trim($_GET['search']) : null;
        $type = isset($_GET['type']) && $_GET['type'] !== '' ? trim($_GET['type']) : null;

        $builds = $this->buildManager->getPaginatedPublicBuilds($page, $limit, $search, $type);
        $total = $this->buildManager->countPublicBuilds($search, $type);
        $totalPages = (int)ceil($total / $limit);

        return $this->json([
            'page' => $page,
            'limit' => $limit,
            'total' => $total,
            'total_pages' => $totalPages,
            'data' => array_map(fn($build) => $build->toArray(), $builds)
        ]);
    }

    public function update($params)
    {
        $userId = \Middleware\AuthMiddleware::requireLogin();
        
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID du build manquant.'], 400);
        }

        $buildId = (int)$params['id'];
        $build = $this->buildManager->findById($buildId);

        if (!$build) {
            return $this->json(['error' => 'Build non trouvé.'], 404);
        }

        // Vérifier que l'utilisateur est propriétaire du build ou admin
        if ($build->getUser_id() !== $userId && ($_SESSION['role'] ?? null) !== 'admin') {
            return $this->json(['error' => 'Vous n\'avez pas la permission de modifier ce build.'], 403);
        }

        $data = json_decode(file_get_contents('php://input'), true);

        if (!$data) {

            return $this->json([
                'error' => 'JSON invalide.'
            ], 400);
        }

        try {
            // Mise à jour des champs
            if (isset($data['title'])) {
                $build->setTitle($data['title']);
            }
            if (isset($data['description'])) {
                $build->setDescription($data['description']);
            }
            if (isset($data['visibility'])) {
                if (in_array($data['visibility'], ['public', 'private', 'team'])) {
                    $build->setVisibility($data['visibility']);
                }
            }
            if (array_key_exists('characterId', $data)) {
                $build->setCharacter_id($data['characterId']);
            }
            if (array_key_exists('itemId', $data)) {
                $build->setItem_id($data['itemId']);
            }
            if (array_key_exists('offeringId', $data)) {
                $build->setOffering_id($data['offeringId']);
            }
            if (array_key_exists('teamId', $data)) {
                $build->setTeam_id($data['teamId']);
            }
            
            $build->setUpdated_at(new \DateTime());

            if ($this->buildManager->update($build)) {
                // Mise à jour des tags
                if (isset($data['tagIds']) && is_array($data['tagIds'])) {
                    $buildTagManager = new \Managers\BuildTagManager();
                    $buildTagManager->removeAllTagsFromBuild($buildId);
                    foreach ($data['tagIds'] as $tagId) {
                        $buildTagManager->addTagToBuild($buildId, $tagId);
                    }
                }
                
                // Log team activity
                if ($build->getTeam_id()) {
                    $userManager = new \Managers\UserManager();
                    $user = $userManager->findById($build->getUser_id());
                    $username = $user ? $user->getUsername() : 'Un membre';
                    $activityManager = new \Managers\TeamActivityManager();
                    $activityManager->log(
                        $build->getTeam_id(),
                        $build->getUser_id(),
                        'build_update',
                        "Le build '{$build->getTitle()}' a été mis à jour par {$username}."
                    );
                }
                
                // Mise à jour des perks
                if (isset($data['perkIds']) && is_array($data['perkIds'])) {
                    $buildPerkManager = new \Managers\BuildPerkManager();
                    $buildPerkManager->removeAllPerksFromBuild($buildId);
                    foreach ($data['perkIds'] as $perkId) {
                        $buildPerkManager->create(new \Models\BuildPerk($buildId, (int)$perkId));
                    }
                }

                // Mise à jour des addons
                if (isset($data['addonIds']) && is_array($data['addonIds'])) {
                    $buildAddonManager = new \Managers\BuildAddonManager();
                    $buildAddonManager->removeAllAddonsFromBuild($buildId);
                    foreach ($data['addonIds'] as $addonId) {
                        $buildAddonManager->create(new \Models\BuildAddon($buildId, (int)$addonId));
                    }
                }
                return $this->json([
                    'message' => 'Build mis à jour avec succès.',
                    'build' => $build->toArray()
                ], 200);
            }

            return $this->json(['error' => 'Erreur lors de la mise à jour du build.'], 500);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    public function delete($params)
    {
        $userId = \Middleware\AuthMiddleware::requireLogin();
        
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID du build manquant.'], 400);
        }

        $buildId = (int)$params['id'];
        $build = $this->buildManager->findById($buildId);

        if (!$build) {
            return $this->json(['error' => 'Build non trouvé.'], 404);
        }

        // Vérifier que l'utilisateur est propriétaire du build ou admin
        if ($build->getUser_id() !== $userId && ($_SESSION['role'] ?? null) !== 'admin') {
            return $this->json(['error' => 'Vous n\'avez pas la permission de supprimer ce build.'], 403);
        }

        try {
            if ($this->buildManager->delete($build)) {
                return $this->json(['message' => 'Build supprimé avec succès.'], 200);
            }

            return $this->json(['error' => 'Erreur lors de la suppression du build.'], 500);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Génère un build aléatoire selon le rôle (survivor ou killer)
     * GET /api/build/random?role=survivor|killer
     */
    public function generateRandomBuild()
    {
        $role = $_GET['role'] ?? null;
        if (!$role || !in_array($role, ['survivor', 'killer'])) {
            return $this->json(['error' => 'Rôle invalide. Choisissez "survivor" ou "killer".'], 400);
        }

        try {
            $db = $this->buildManager->getDb();

            // 4 perks aléatoires selon la catégorie (survivor/killer ou general)
            $perkCategory = $role === 'survivor' ? 'survivor' : 'killer';
            $perkQuery = $db->prepare("
                SELECT * FROM perks 
                WHERE category = :cat OR category = 'general' 
                ORDER BY RAND() 
                LIMIT 4
            ");
            $perkQuery->execute(['cat' => $perkCategory]);
            $perks = $perkQuery->fetchAll(\PDO::FETCH_ASSOC);

            // 1 personnage aléatoire
            $charQuery = $db->prepare("SELECT * FROM characters WHERE role = :role ORDER BY RAND() LIMIT 1");
            $charQuery->execute(['role' => $role]);
            $character = $charQuery->fetch(\PDO::FETCH_ASSOC);

            // 1 offering aléatoire (role = survivor/killer ou 'any')
            $offerQuery = $db->prepare("SELECT * FROM offerings WHERE role = :role OR role = 'any' ORDER BY RAND() LIMIT 1");
            $offerQuery->execute(['role' => $role]);
            $offering = $offerQuery->fetch(\PDO::FETCH_ASSOC);

            $item = null;
            $addons = [];

            if ($role === 'survivor') {
                // 1 item aléatoire
                $itemQuery = $db->query("SELECT * FROM items ORDER BY RAND() LIMIT 1");
                $item = $itemQuery->fetch(\PDO::FETCH_ASSOC);

                if ($item && $item['item_type_id']) {
                    // 2 addons liés à ce type d'item
                    $addonQuery = $db->prepare("SELECT * FROM addons WHERE item_type_id = :type_id AND role = 'survivor' ORDER BY RAND() LIMIT 2");
                    $addonQuery->execute(['type_id' => $item['item_type_id']]);
                    $addons = $addonQuery->fetchAll(\PDO::FETCH_ASSOC);
                }
            } else {
                // Killer: 2 addons liés au personnage (killer)
                if ($character && $character['id']) {
                    $addonQuery = $db->prepare("SELECT * FROM addons WHERE character_id = :char_id AND role = 'killer' ORDER BY RAND() LIMIT 2");
                    $addonQuery->execute(['char_id' => $character['id']]);
                    $addons = $addonQuery->fetchAll(\PDO::FETCH_ASSOC);
                }
            }

            return $this->json([
                'role'       => $role,
                'character'  => $character ?: null,
                'perks'      => $perks,
                'item'       => $item ?: null,
                'addons'     => $addons,
                'offering'   => $offering ?: null,
            ], 200);

        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Analyse les synergies d'un build en cours de création
     * POST /api/build/analyze-synergy
     */
    public function analyzeSynergy()
    {
        $data = json_decode(file_get_contents('php://input'), true);
        
        $perkIds = $data['perkIds'] ?? [];
        $category = $data['category'] ?? 'survivor'; // survivor ou killer
        
        $synergyService = new \Services\SynergyService();
        
        $analysis = $synergyService->calculateBuildSynergy($perkIds);
        
        // Recommandations (3 perks max)
        $recommendations = $synergyService->getRecommendations($perkIds, $category, 3);
        $recArray = array_map(function($p) {
            return [
                'id' => $p->getId(),
                'name' => $p->getName(),
                'icon' => $p->getIcon(),
                'description' => $p->getDescription()
            ];
        }, $recommendations);
        
        return $this->json([
            'score' => $analysis['score'],
            'details' => $analysis['details'],
            'recommendations' => $recArray
        ], 200);
    }
}
