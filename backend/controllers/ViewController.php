<?php

namespace Controllers;

use Services\BuildService;
use Middleware\AuthMiddleware;
use Middleware\AdminMiddleware;
use Managers\BuildManager;
use Managers\UserManager;
use Managers\PerkManager;
use Managers\AddonManager;
use Managers\ItemManager;
use Managers\CharacterManager;
use Managers\FavoriteManager;

class ViewController extends AbstractController
{
    private $userManager;

    public function __construct()
    {
        $this->userManager = new UserManager();
    }

    public function home()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        $buildManager = new BuildManager();
        $favoriteManager = new FavoriteManager();

        $userId = $_SESSION['user_id'] ?? null;
        $myBuilds = [];
        $myFavorites = [];

        if ($userId) {
            $rawMyBuilds = $buildManager->getPaginatedUserBuilds((int)$userId, 1, 5, null, null);
            $myBuilds = $buildManager->enrichBuilds($rawMyBuilds);

            $rawFavorites = $favoriteManager->findUserFavoriteBuilds((int)$userId, 5);
            $myFavorites = $buildManager->enrichBuilds($rawFavorites);
        }

        $rawPublic = $buildManager->getPaginatedPublicBuilds(1, 5, null, null);
        $latestPublicBuilds = $buildManager->enrichBuilds($rawPublic);

        $data = [
            'username' => $_SESSION['username'] ?? null,
            'myBuilds' => $myBuilds,
            'myFavorites' => $myFavorites,
            'latestPublicBuilds' => $latestPublicBuilds
        ];

        $this->render('home', $data);
    }

    public function login()
    {
        $this->render('login');
    }

    public function register()
    {
        $this->render('register');
    }

    public function verify()
    {
        $this->render('verify');
    }

    public function profile()
    {
        AuthMiddleware::requireLogin();

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        $data = [
            'username' => $_SESSION['username'] ?? null
        ];

        $this->render('profile', $data);
    }

    public function settings()
    {
        AuthMiddleware::requireLogin();
        $this->render('settings');
    }

    public function publicProfile($params)
    {
        if (!isset($params['id'])) {
            $this->redirect('/builds');
            exit;
        }

        $this->render('profile-detail');
    }

    public function teams()
    {
        AuthMiddleware::requireLogin();
        $this->render('team-list');
    }

    public function myTeams()
    {
        AuthMiddleware::requireLogin();
        $this->render('my-teams');
    }

    public function teamDetail($params)
    {
        AuthMiddleware::requireLogin();
        if (!isset($params['id'])) {
            $this->redirect('/teams');
            exit;
        }

        $this->render('team-detail');
    }

    public function myBuilds()
    {
        AuthMiddleware::requireLogin();

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        // Pagination parameters
        $page = isset($_GET['page']) && is_numeric($_GET['page']) && $_GET['page'] > 0 ? (int) $_GET['page'] : 1;
        $limit = 24;

        // Filters
        $search    = isset($_GET['search']) && $_GET['search'] !== '' ? trim($_GET['search']) : null;
        $typeFilter = isset($_GET['type'])   && $_GET['type']   !== '' ? trim($_GET['type'])   : null;

        // Retrieve user's builds
        $buildManager = new BuildManager();
        $rawBuilds = $buildManager->getPaginatedUserBuilds($_SESSION['user_id'], $page, $limit, $search, $typeFilter);
        // Determine if there are more builds for next page
        $totalBuilds = $buildManager->countUserBuilds($_SESSION['user_id'], $search, $typeFilter);
        $hasMore = $page * $limit < $totalBuilds;

        // Enrich with perks, item, character info (same as public builds)
        $builds = $buildManager->enrichBuilds($rawBuilds);

        $data = [
            'username' => $_SESSION['username'] ?? null,
            'builds' => $builds,
            'totalBuilds' => $totalBuilds,
            'page' => $page,
            'hasMore' => $hasMore,
            'search' => $search,
            'type' => $typeFilter
        ];

        $this->render('my-builds', $data);
    }

    public function notifications()
    {
        AuthMiddleware::requireLogin();
        
        $data = [
            'username' => $_SESSION['username'] ?? null
        ];

        $this->render('notifications', $data);
    }

    public function builds()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        // Pagination parameters
        $page   = isset($_GET['page']) && is_numeric($_GET['page']) && $_GET['page'] > 0 ? (int) $_GET['page'] : 1;
        $limit  = 12;

        // Filters
        $search    = isset($_GET['search']) && $_GET['search'] !== '' ? trim($_GET['search']) : null;
        $typeFilter = isset($_GET['type'])   && $_GET['type']   !== '' ? trim($_GET['type'])   : null;
        $sortBy    = isset($_GET['sort'])    && $_GET['sort']   !== '' ? trim($_GET['sort'])    : 'latest';

        // Retrieve only public builds
        $buildManager = new BuildManager();
        $rawBuilds    = $buildManager->getPaginatedPublicBuilds($page, $limit, $search, $typeFilter, $sortBy);
        $totalBuilds  = $buildManager->countPublicBuilds($search, $typeFilter);
        $hasMore      = $page * $limit < $totalBuilds;

        // Enrich with perks, item, character info
        $builds = $buildManager->enrichBuilds($rawBuilds);

        $data = [
            'username'    => $_SESSION['username'] ?? null,
            'builds'      => $builds,
            'totalBuilds' => $totalBuilds,
            'page'        => $page,
            'hasMore'     => $hasMore,
        ];

        $this->render('builds', $data);
    }

    public function buildDetail($params)
    {
        if (!isset($params['id'])) {
            $this->redirect('/builds');
            exit;
        }

        $this->render('build-detail');
    }

    public function createBuild()
    {
        AuthMiddleware::requireLogin();

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        $this->render('create-build');
    }

    public function editBuild($params)
    {
        AuthMiddleware::requireLogin();

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }

        if (!isset($params['id'])) {
            $this->redirect('/builds');
            exit;
        }

        $buildManager = new BuildManager();
        $build = $buildManager->findById((int)$params['id']);

        if (!$build) {
            http_response_code(404);
            $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
            include ROOT_PATH . '/frontend/pages/404.phtml';
            exit;
        }

        // Vérifier que l'utilisateur est propriétaire du build ou admin
        if ($build->getUser_id() !== $_SESSION['user_id'] && $_SESSION['role'] !== 'admin') {
            http_response_code(403);
            $basePath = str_replace('/index.php', '', $_SERVER['SCRIPT_NAME']);
            include ROOT_PATH . '/frontend/pages/404.phtml';
            exit;
        }

        $data = [
            'buildId' => $params['id']
        ];

        $this->render('edit-build', $data);
    }

    public function adminDashboard()
    {
        AdminMiddleware::requireAdmin();
        $this->render('admin/dashboard');
    }

    public function listUsers()
    {
        AdminMiddleware::requireAdmin();
        $users = $this->userManager->findAll();
        $this->render('admin/users', ['users' => $users]);
    }

    public function createPerk()
    {
        AdminMiddleware::requireAdmin();
        $roles = ['survivor', 'killer'];
        $this->render('admin/create-perk', ["roles" => $roles]);
    }

    public function createAddon()
    {
        AdminMiddleware::requireAdmin();
        $roles = ['survivor', 'killer'];
        $itemTypeManager = new \Managers\ItemTypeManager();
        $characterManager = new \Managers\CharacterManager();
        
        $itemTypes = $itemTypeManager->findAll();
        $characters = $characterManager->findAll();
        
        $this->render('admin/create-addon', [
            "roles" => $roles,
            "itemTypes" => $itemTypes,
            "characters" => $characters
        ]);
    }

    public function createItem()
    {
        AdminMiddleware::requireAdmin();
        $roles = ['survivor', 'killer'];
        $itemTypeManager = new \Managers\ItemTypeManager();
        $itemTypes = $itemTypeManager->findAll();
        
        $this->render('admin/create-item', [
            "roles" => $roles,
            "itemTypes" => $itemTypes
        ]);
    }

    public function createOffering()
    {
        AdminMiddleware::requireAdmin();
        $roles = ['survivor', 'killer'];
        $this->render('admin/create-offering', ["roles" => $roles]);
    }

    public function listPerks()
    {
        AdminMiddleware::requireAdmin();
        $manager = new PerkManager();
        $perks = $manager->findAll();
        $this->render('admin/perks', ['perks' => $perks]);
    }

    public function listOfferings()
    {
        AdminMiddleware::requireAdmin();
        $manager = new \Managers\OfferingManager();
        $offerings = $manager->findAll();
        $this->render('admin/offerings', ['offerings' => $offerings]);
    }

    public function listAddons()
    {
        AdminMiddleware::requireAdmin();
        $manager = new AddonManager();
        $addons = $manager->findAll();

        $itemTypeManager = new \Managers\ItemTypeManager();
        $itemTypes = $itemTypeManager->findAll();
        $itemTypeMap = [];
        foreach ($itemTypes as $type) {
            $itemTypeMap[$type->getId()] = $type->getName();
        }

        $characterManager = new \Managers\CharacterManager();
        $characters = $characterManager->findAll();
        $characterMap = [];
        foreach ($characters as $char) {
            $characterMap[$char->getId()] = $char->getName();
        }

        $this->render('admin/addons', [
            'addons' => $addons,
            'itemTypeMap' => $itemTypeMap,
            'characterMap' => $characterMap
        ]);
    }

    public function listItems()
    {
        AdminMiddleware::requireAdmin();
        $manager = new ItemManager();
        $items = $manager->findAll();

        $itemTypeManager = new \Managers\ItemTypeManager();
        $itemTypes = $itemTypeManager->findAll();
        $itemTypeMap = [];
        foreach ($itemTypes as $type) {
            $itemTypeMap[$type->getId()] = $type->getName();
        }

        $this->render('admin/items', [
            'items' => $items,
            'itemTypeMap' => $itemTypeMap
        ]);
    }

    public function listCharacters()
    {
        AdminMiddleware::requireAdmin();
        $manager = new CharacterManager();
        $characters = $manager->findAll();
        $this->render('admin/characters', ['characters' => $characters]);
    }

    public function listTeams()
    {
        AdminMiddleware::requireAdmin();
        // Le frontend js se chargera de fetch les teams
        $this->render('admin/teams');
    }

    public function randomGenerator()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        $this->render('random-generator');
    }
}