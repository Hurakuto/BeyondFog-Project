<?php

namespace Controllers;

use Services\TeamService;
use Middleware\AuthMiddleware;
use Managers\BuildManager;
use Managers\TeamManager;
use Managers\UserManager;

class TeamController extends AbstractController
{
    private $teamService;

    public function __construct()
    {
        $this->teamService = new TeamService();
    }

    /**
     * Créer une nouvelle équipe
     */
    public function create()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['name'])) {
            return $this->json(['error' => 'Le nom de l\'équipe est obligatoire.'], 400);
        }

        try {
            $team = $this->teamService->createTeam(
                $userId,
                $data['name'],
                $data['description'] ?? null
            );

            return $this->json([
                'message' => 'Équipe créée avec succès.',
                'team' => $team->toArray()
            ], 201);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Inviter un joueur dans une équipe
     */
    public function invite()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['team_id']) || !isset($data['email'])) {
            return $this->json(['error' => 'L\'ID de l\'équipe et l\'email sont obligatoires.'], 400);
        }

        try {
            $invitation = $this->teamService->inviteUser(
                $userId,
                (int)$data['team_id'],
                $data['email']
            );

            return $this->json([
                'message' => 'Invitation envoyée avec succès.',
                'invitation' => $invitation
            ], 201);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Obtenir les invitations en attente pour l'utilisateur
     */
    public function getMyInvitations()
    {
        $userId = AuthMiddleware::requireLogin();
        try {
            $invitations = $this->teamService->getPendingInvitations($userId);
            return $this->json(['invitations' => $invitations], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Demander l'acceptation (envoie l'e-mail avec le code)
     */
    public function requestAccept()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['invitation_id'])) {
            return $this->json(['error' => 'L\'ID de l\'invitation est obligatoire.'], 400);
        }

        try {
            $this->teamService->requestAcceptInvitation($userId, (int)$data['invitation_id']);
            return $this->json(['message' => 'Code de vérification envoyé par e-mail.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Valider l'acceptation avec le code
     */
    public function acceptInvitation()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['invitation_id']) || !isset($data['code'])) {
            return $this->json(['error' => 'L\'ID de l\'invitation et le code sont obligatoires.'], 400);
        }

        try {
            $this->teamService->acceptInvitation($userId, (int)$data['invitation_id'], $data['code']);
            return $this->json(['message' => 'Invitation acceptée avec succès.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Refuser une invitation
     */
    public function declineInvitation()
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['invitation_id'])) {
            return $this->json(['error' => 'L\'ID de l\'invitation est obligatoire.'], 400);
        }

        try {
            $this->teamService->declineInvitation($userId, (int)$data['invitation_id']);
            return $this->json(['message' => 'Invitation refusée.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Obtenir les équipes de l'utilisateur
     */
    public function getUserTeams()
    {
        $userId = AuthMiddleware::requireLogin();
        try {
            $teams = $this->teamService->getUserTeams($userId);
            return $this->json(['teams' => $teams], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Admin: Lister toutes les équipes
     */
    public function getAllTeams()
    {
        // On pourrait vérifier le rôle Admin ici ou dans un Middleware
        AuthMiddleware::requireLogin();
        if (($_SESSION['role'] ?? '') !== 'admin') {
            return $this->json(['error' => 'Accès refusé.'], 403);
        }

        try {
            $teams = $this->teamService->getAllTeams();
            return $this->json(['teams' => $teams], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Admin: Supprimer une équipe
     */
    public function deleteTeam($params)
    {
        AuthMiddleware::requireLogin();
        if (($_SESSION['role'] ?? '') !== 'admin') {
            return $this->json(['error' => 'Accès refusé.'], 403);
        }

        if (!isset($params['id'])) {
            return $this->json(['error' => 'L\'ID de l\'équipe est obligatoire.'], 400);
        }

        try {
            $this->teamService->deleteTeam((int)$params['id']);
            return $this->json(['message' => 'Équipe supprimée avec succès.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Capitaine: Supprimer son équipe
     */
    public function deleteTeamAsCaptain($params)
    {
        $userId = AuthMiddleware::requireLogin();

        if (!isset($params['id'])) {
            return $this->json(['error' => 'L\'ID de l\'équipe est obligatoire.'], 400);
        }

        $teamId = (int)$params['id'];

        try {
            $teamManager = new \Managers\TeamManager();
            $team = $teamManager->findById($teamId);

            if (!$team) {
                return $this->json(['error' => 'Équipe non trouvée.'], 404);
            }

            // Vérifier que l'utilisateur actuel est le capitaine de l'équipe
            $member = $teamManager->getMember($teamId, $userId);
            if (!$member || $member->getRole() !== 'captain') {
                return $this->json(['error' => 'Accès refusé. Seul le capitaine peut supprimer l\'équipe.'], 403);
            }

            $this->teamService->deleteTeam($teamId);
            return $this->json(['message' => 'Équipe supprimée avec succès.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Obtenir toutes les équipes publiques
     */
    public function getPublicTeams()
    {
        try {
            $search = $_GET['search'] ?? '';
            $teams = $this->teamService->getPublicTeams($search);
            return $this->json(['teams' => $teams], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Modifier une équipe
     */
    public function update($params)
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID de l\'équipe manquant.'], 400);
        }

        if (!isset($data['name'])) {
            return $this->json(['error' => 'Le nom de l\'équipe est obligatoire.'], 400);
        }

        try {
            $team = $this->teamService->updateTeam(
                $userId,
                (int)$params['id'],
                $data['name'],
                $data['description'] ?? null
            );

            return $this->json([
                'message' => 'Équipe modifiée avec succès.',
                'team' => $team->toArray()
            ], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Retirer un membre
     */
    public function removeMember($params)
    {
        $userId = AuthMiddleware::requireLogin();

        if (!isset($params['teamId']) || !isset($params['userId'])) {
            return $this->json(['error' => 'IDs manquants.'], 400);
        }

        try {
            $this->teamService->removeMember($userId, (int)$params['teamId'], (int)$params['userId']);
            return $this->json(['message' => 'Membre retiré avec succès.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Quitter une équipe
     */
    public function leaveTeam($params)
    {
        $userId = AuthMiddleware::requireLogin();

        if (!isset($params['teamId'])) {
            return $this->json(['error' => 'ID de l\'équipe manquant.'], 400);
        }

        try {
            $this->teamService->removeMember($userId, (int)$params['teamId'], $userId);
            return $this->json(['message' => 'Vous avez quitté l\'équipe.'], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Obtenir les détails d'une équipe
     */
    public function getTeam($params)
    {
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID manquant.'], 400);
        }

        try {
            $teamManager = new TeamManager();
            $userManager = new UserManager();

            $team = $teamManager->findById((int)$params['id']);
            if (!$team) {
                return $this->json(['error' => 'Équipe non trouvée.'], 404);
            }

            $owner = $userManager->findById($team->getOwner_id());
            
            $members = $teamManager->findMembers($team->getId());
            $membersData = [];
            
            // On vérifie le rôle de l'utilisateur actuel pour la gestion
            if (session_status() === PHP_SESSION_NONE) { session_start(); }
            $currentUserId = $_SESSION['user_id'] ?? null;
            $currentUserRoleInTeam = null;

            foreach ($members as $m) {
                $u = $userManager->findById($m->getUser_id());
                if ($u) {
                    if ((int)$currentUserId === $u->getId()) {
                        $currentUserRoleInTeam = $m->getRole();
                    }
                    $membersData[] = [
                        'id' => $u->getId(),
                        'username' => $u->getUsername(),
                        'role' => $m->getRole(),
                        'joined_at' => $m->getJoined_at()->format('Y-m-d H:i:s'),
                    ];
                }
            }

            // Fallback pour s'assurer que le propriétaire est toujours listé (cas de données corrompues)
            $ownerFound = false;
            foreach ($membersData as $m) {
                if ($m['id'] === $team->getOwner_id()) {
                    $ownerFound = true;
                    break;
                }
            }
            if (!$ownerFound && $owner) {
                if ((int)$currentUserId === $owner->getId()) {
                    $currentUserRoleInTeam = 'captain';
                }
                $membersData[] = [
                    'id' => $owner->getId(),
                    'username' => $owner->getUsername(),
                    'role' => 'captain',
                    'joined_at' => $team->getCreated_at()->format('Y-m-d H:i:s')
                ];
            }

            // Permissions
            $isCaptain = ($currentUserRoleInTeam === 'captain');
            $canEdit = $isCaptain;
            $canInvite = ($currentUserRoleInTeam === 'captain' || $currentUserRoleInTeam === 'manager');

            foreach ($membersData as &$m) {
                $m['can_remove'] = $isCaptain && $m['id'] !== $team->getOwner_id();
            }

            $invitations = [];
            if ($isCaptain) {
                // Fetch pending invitations (we don't have a direct function for teamId pending, we'll write a query or skip it)
                $query = $teamManager->getDb()->prepare('SELECT * FROM team_invitations WHERE team_id = :team_id AND status = "pending"');
                $query->execute(['team_id' => $team->getId()]);
                $invitations = $query->fetchAll();
            }

            return $this->json([
                'team' => [
                    'id' => $team->getId(),
                    'name' => $team->getName(),
                    'description' => $team->getDescription(),
                    'created_at' => $team->getCreated_at()->format('Y-m-d H:i:s'),
                    'leader_name' => $owner ? $owner->getUsername() : 'Inconnu',
                    'members' => $membersData,
                    'pending_invitations' => $invitations,
                    'can_edit' => $canEdit,
                    'can_invite' => $canInvite,
                    'is_captain' => $isCaptain,
                    'is_member' => $currentUserRoleInTeam !== null,
                    'is_admin' => ($_SESSION['role'] ?? '') === 'admin'
                ]
            ], 200);
        } catch (Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Obtenir les builds d'une équipe (membres et admins uniquement)
     */
    public function getTeamBuilds($params)
    {
        $userId = AuthMiddleware::requireLogin();

        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID de l\'équipe manquant.'], 400);
        }

        $teamId = (int)$params['id'];

        try {
            $teamManager = new TeamManager();
            $team = $teamManager->findById($teamId);

            if (!$team) {
                return $this->json(['error' => 'Équipe non trouvée.'], 404);
            }

            // Vérifier que l'utilisateur est membre de l'équipe ou admin
            $isMember = $teamManager->isMember($teamId, $userId);
            $isAdmin = ($_SESSION['role'] ?? '') === 'admin';

            if (!$isMember && !$isAdmin) {
                return $this->json(['error' => 'Accès refusé. Vous devez être membre de l\'équipe.'], 403);
            }

            $buildManager = new BuildManager();
            $builds = $buildManager->findByTeamId($teamId);

            return $this->json(['builds' => $builds], 200);
        } catch (Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Obtenir les activités récentes d'une équipe
     */
    public function getActivities($params)
    {
        $userId = AuthMiddleware::requireLogin();

        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID de l\'équipe manquant.'], 400);
        }

        $teamId = (int)$params['id'];

        try {
            $teamManager = new TeamManager();
            $team = $teamManager->findById($teamId);

            if (!$team) {
                return $this->json(['error' => 'Équipe non trouvée.'], 404);
            }

            // Vérifier que l'utilisateur est membre de l'équipe ou admin
            $isMember = $teamManager->isMember($teamId, $userId);
            $isAdmin = ($_SESSION['role'] ?? '') === 'admin';

            if (!$isMember && !$isAdmin) {
                return $this->json(['error' => 'Accès refusé.'], 403);
            }

            $activityManager = new \Managers\TeamActivityManager();
            $activities = $activityManager->findByTeamId($teamId);

            return $this->json(['activities' => $activities], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }
}