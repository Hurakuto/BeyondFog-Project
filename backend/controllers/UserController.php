<?php

namespace Controllers;

use Managers\UserManager;
use Models\User;
use Middleware\AuthMiddleware;

class UserController extends AbstractController
{
    private $userManager;

    public function __construct()
    {
        $this->userManager = new UserManager();
    }

    public function register($params)
    {
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['username']) || !isset($data['email']) || !isset($data['password'])) {
            return $this->json(['error' => 'Veuillez fournir un pseudo, un email et un mot de passe.'], 400);
        }

        if ($this->userManager->findByEmail($data['email'])) {
            return $this->json(['error' => 'Cet email est déjà utilisé.'], 400);
        }

        if ($this->userManager->findByUsername($data['username'])) {
            return $this->json(['error' => 'Ce pseudo est déjà utilisé.'], 400);
        }

        $hashedPassword = password_hash($data['password'], PASSWORD_DEFAULT);
        $verificationCode = sprintf("%06d", mt_rand(1, 999999));

        $user = $this->userManager->create([
            'username' => $data['username'],
            'email' => $data['email'],
            'password' => $hashedPassword,
            'verification_code' => $verificationCode
        ]);

        if ($user) {
            require_once ROOT_PATH . '/backend/utils/Mailer.php';
            \Utils\Mailer::sendVerificationCode($data['email'], $verificationCode, $data['username']);
            return $this->json([
                'message' => 'Inscription réussie. Veuillez vérifier votre e-mail.',
                'require_verification' => true
            ], 201);
        }

        return $this->json(['error' => 'Erreur lors de l\'inscription.'], 500);
    }

    public function login($params)
    {
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['email']) || !isset($data['password'])) {
            return $this->json(['error' => 'Veuillez fournir un email et un mot de passe.'], 400);
        }

        $user = $this->userManager->findByEmail($data['email']);

        if (!$user) {
            return $this->json(['error' => 'Identifiants incorrects.'], 401);
        }

        if (!$user->isVerified()) {
            return $this->json(['error' => 'Veuillez vérifier votre compte avec le code reçu par e-mail avant de vous connecter.', 'require_verification' => true], 403);
        }

        if (password_verify($data['password'], $user->getPassword())) {
            if (session_status() === PHP_SESSION_NONE) {
                session_start();
            }

            $_SESSION['user_id'] = $user->getId();
            $_SESSION['username'] = $user->getUsername();
            $_SESSION['role'] = $user->getRole();

            return $this->json([
                'message' => 'Connexion réussie.',
                'user' => [
                    'id' => $user->getId(),
                    'username' => $user->getUsername(),
                    'role' => $user->getRole()
                ]
            ], 200);
        }

        return $this->json(['error' => 'Identifiants incorrects.'], 401);
    }

    public function logout()
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        session_unset();
        session_destroy();

        return $this->json(['message' => 'Déconnexion réussie.'], 200);
    }

    public function getProfile()
    {
        $userId = AuthMiddleware::requireLogin();
        $user = $this->userManager->findById($userId);

        if (!$user) {
            return $this->json(['error' => 'Utilisateur non trouvé.'], 404);
        }

        return $this->json([
            'user' => [
                'id' => $user->getId(),
                'username' => $user->getUsername(),
                'email' => $user->getEmail(),
                'avatar' => $user->getAvatar(),
                'bio' => $user->getBio(),
                'role' => $user->getRole(),
                'created_at' => $user->getCreatedAt()->format('Y-m-d H:i:s'),
                'updated_at' => $user->getUpdatedAt()->format('Y-m-d H:i:s')
            ]
        ], 200);
    }

    public function getPublicProfile($params)
    {
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID utilisateur manquant.'], 400);
        }

        $userId = (int)$params['id'];
        $user = $this->userManager->findById($userId);

        if (!$user) {
            return $this->json(['error' => 'Utilisateur non trouvé.'], 404);
        }

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        $isAdmin = isset($_SESSION['role']) && $_SESSION['role'] === 'admin';

        $buildManager = new \Managers\BuildManager();
        if ($isAdmin) {
            $builds = $buildManager->getUserAllBuilds($userId);
        } else {
            $builds = $buildManager->getUserPublicBuilds($userId);
        }

        // Enrich the builds so they include perks, items, etc.
        $enrichedBuilds = $buildManager->enrichBuilds($builds);

        return $this->json([
            'user' => [
                'id' => $user->getId(),
                'username' => $user->getUsername(),
                'avatar' => $user->getAvatar(),
                'bio' => $user->getBio(),
                'role' => $user->getRole(),
                'created_at' => $user->getCreatedAt()->format('Y-m-d H:i:s')
            ],
            'builds' => $enrichedBuilds,
            'isAdminViewer' => $isAdmin
        ], 200);
    }

    public function getDashboardStats()
    {
        $userId = AuthMiddleware::requireLogin();

        $buildManager    = new \Managers\BuildManager();
        $favoriteManager = new \Managers\FavoriteManager();
        $teamManager     = new \Managers\TeamManager();

        $buildCount    = $buildManager->countUserBuilds($userId, null, null);
        $favoriteCount = $favoriteManager->countByUser($userId);

        $teams         = $teamManager->findTeamsByUser($userId);
        $teamCount     = count($teams);

        $user          = $this->userManager->findById($userId);
        $invitations   = $teamManager->findPendingInvitationsByEmail($user->getEmail());
        $invitationCount = count($invitations);

        // ── Average synergy score across all user builds ──
        $avgSynergy = null;
        try {
            $db = \Database::getInstance();
            // Fetch all build IDs for this user
            $stmt = $db->prepare('SELECT id FROM builds WHERE user_id = :uid');
            $stmt->execute(['uid' => $userId]);
            $buildIds = array_column($stmt->fetchAll(), 'id');

            if (!empty($buildIds)) {
                $placeholders = implode(',', array_fill(0, count($buildIds), '?'));
                $perkStmt = $db->prepare("
                    SELECT build_id, perk_id FROM build_perks WHERE build_id IN ($placeholders)
                ");
                $perkStmt->execute($buildIds);
                $perksPerBuild = [];
                foreach ($perkStmt->fetchAll() as $row) {
                    $perksPerBuild[(int)$row['build_id']][] = (int)$row['perk_id'];
                }

                $synergyService = new \Services\SynergyService();
                $scores = [];
                foreach ($perksPerBuild as $bPerkIds) {
                    $analysis = $synergyService->calculateBuildSynergy($bPerkIds);
                    $scores[] = $analysis['score'];
                }

                if (!empty($scores)) {
                    $avgSynergy = (int) round(array_sum($scores) / count($scores));
                }
            }
        } catch (\Exception $e) {
            // Non-blocking — just leave null
        }

        return $this->json([
            'build_count'      => $buildCount,
            'favorite_count'   => $favoriteCount,
            'team_count'       => $teamCount,
            'invitation_count' => $invitationCount,
            'avg_synergy'      => $avgSynergy,
        ], 200);
    }

    public function getUserFavorites()
    {
        $userId = AuthMiddleware::requireLogin();
        $limit = isset($_GET['limit']) ? (int)$_GET['limit'] : 5;

        $favoriteManager = new \Managers\FavoriteManager();
        $builds = $favoriteManager->findUserFavoriteBuilds($userId, $limit);

        // Enrich the builds
        $buildManager = new \Managers\BuildManager();
        $enrichedBuilds = $buildManager->enrichBuilds($builds);

        return $this->json(['favorites' => $enrichedBuilds], 200);
    }

    public function updateProfile()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!$data) {
            return $this->json(['error' => 'Données invalides.'], 400);
        }

        $updateData = [];

        // Validation du nom d'utilisateur
        if (isset($data['username'])) {
            $username = trim($data['username']);
            if (strlen($username) < 3) {
                return $this->json(['error' => 'Le pseudo doit contenir au moins 3 caractères.'], 400);
            }
            // Vérifier s'il est déjà pris par un AUTRE utilisateur
            $existing = $this->userManager->findByUsername($username);
            if ($existing && $existing->getId() !== $userId) {
                return $this->json(['error' => 'Ce pseudo est déjà utilisé.'], 400);
            }
            $updateData['username'] = $username;
        }

        // Validation de l'email
        if (isset($data['email'])) {
            $email = trim($data['email']);
            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                return $this->json(['error' => 'Adresse e-mail invalide.'], 400);
            }
            // Vérifier s'il est déjà pris par un AUTRE utilisateur
            $existing = $this->userManager->findByEmail($email);
            if ($existing && $existing->getId() !== $userId) {
                return $this->json(['error' => 'Cet e-mail est déjà utilisé.'], 400);
            }
            $updateData['email'] = $email;
        }

        // Bio
        if (isset($data['bio'])) {
            $updateData['bio'] = trim($data['bio']);
        }

        // Avatar
        if (isset($data['avatar'])) {
            $updateData['avatar'] = trim($data['avatar']);
        }

        // Changement de mot de passe
        if (!empty($data['password'])) {
            if (strlen($data['password']) < 6) {
                return $this->json(['error' => 'Le mot de passe doit contenir au moins 6 caractères.'], 400);
            }
            $updateData['password'] = password_hash($data['password'], PASSWORD_DEFAULT);
        }

        if (empty($updateData)) {
            return $this->json(['message' => 'Aucune modification apportée.'], 200);
        }

        // Récupérer l'utilisateur actuel
        $user = $this->userManager->findById($userId);
        if (!$user) {
            return $this->json(['error' => 'Utilisateur non trouvé.'], 404);
        }

        // Appliquer les modifications à l'objet User
        if (isset($updateData['username'])) {
            $user->setUsername($updateData['username']);
        }
        if (isset($updateData['email'])) {
            $user->setEmail($updateData['email']);
        }
        if (isset($updateData['bio'])) {
            $user->setBio($updateData['bio']);
        }
        if (isset($updateData['avatar'])) {
            $user->setAvatar($updateData['avatar']);
        }
        if (isset($updateData['password'])) {
            $user->setPassword($updateData['password']);
        }

        $success = $this->userManager->update($user);

        if ($success) {
            // Mettre à jour la session
            if (isset($updateData['username'])) {
                $_SESSION['username'] = $updateData['username'];
            }

            // Récupérer le profil mis à jour
            $updatedUser = $this->userManager->findById($userId);
            return $this->json([
                'message' => 'Profil mis à jour avec succès.',
                'user' => [
                    'id' => $updatedUser->getId(),
                    'username' => $updatedUser->getUsername(),
                    'email' => $updatedUser->getEmail(),
                    'avatar' => $updatedUser->getAvatar(),
                    'bio' => $updatedUser->getBio(),
                    'role' => $updatedUser->getRole()
                ]
            ], 200);
        }

        return $this->json(['error' => 'Erreur lors de la mise à jour du profil.'], 500);
    }

    public function verifyCode()
    {
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['email']) || !isset($data['code'])) {
            return $this->json(['error' => 'Email ou code manquant.'], 400);
        }

        $success = $this->userManager->verifyUser($data['email'], $data['code']);

        if ($success) {
            $user = $this->userManager->findByEmail($data['email']);
            if ($user) {
                if (session_status() === PHP_SESSION_NONE) {
                    session_start();
                }

                $_SESSION['user_id'] = $user->getId();
                $_SESSION['username'] = $user->getUsername();
                $_SESSION['role'] = $user->getRole();
            }

            return $this->json(['message' => 'Compte vérifié avec succès. Connexion en cours...'], 200);
        }

        return $this->json(['error' => 'Code de vérification invalide ou compte déjà vérifié.'], 400);
    }

    public function deleteAccount()
    {
        $userId = AuthMiddleware::requireLogin();
        
        $success = $this->userManager->delete($userId);
        if ($success) {
            if (session_status() === PHP_SESSION_NONE) {
                session_start();
            }
            session_unset();
            session_destroy();
            return $this->json(['message' => 'Compte supprimé avec succès.'], 200);
        }

        return $this->json(['error' => 'Erreur lors de la suppression du compte.'], 500);
    }
}
