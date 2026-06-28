<?php
namespace Services;
use Managers\TeamManager;
use Managers\UserManager;
use Models\Team;
use Models\TeamMember;
use Models\TeamInvitation;
use Utils\Mailer;

class TeamService
{
    private $teamManager;
    private $userManager;

    public function __construct()
    {
        $this->teamManager = new TeamManager();
        $this->userManager = new UserManager();
    }

    /**
     * Créer une nouvelle équipe
     */
    public function createTeam(int $userId, string $name, ?string $description = null): Team
    {
        // Vérifier que l'utilisateur existe
        $user = $this->userManager->findById($userId);
        if (!$user) {
            throw new \Exception("Utilisateur non trouvé.");
        }

        // Vérifier que le nom n'est pas déjà pris
        if ($this->teamManager->findByName($name)) {
            throw new \Exception("Ce nom d'équipe est déjà utilisé.");
        }

        // Créer l'équipe
        $team = new Team(
            $name,
            $description,
            null,
            $userId,
            new \DateTime(),
            null
        );

        $team = $this->teamManager->create($team);
        if (!$team) {
            throw new \Exception("Erreur lors de la création de l'équipe.");
        }

        $teamId = $team->getId();

        // Ajouter le créateur comme capitaine
        $captain = new TeamMember($teamId, $userId, 'captain', new \DateTime());
        $this->teamManager->addMember($captain);

        // Log activity
        $activityManager = new \Managers\TeamActivityManager();
        $activityManager->log($teamId, $userId, 'team_create', "L'équipe a été créée par {$user->getUsername()}.");

        return $team;
    }

    /**
     * Inviter un utilisateur dans une équipe
     */
    public function inviteUser(int $invitedBy, int $teamId, string $email): array
    {
        // Vérifier que l'équipe existe
        $team = $this->teamManager->findById($teamId);
        if (!$team) {
            throw new \Exception("Équipe non trouvée.");
        }

        // Vérifier que l'utilisateur a le droit d'inviter (capitaine ou manager)
        $member = $this->teamManager->getMember($teamId, $invitedBy);
        if (!$member || !in_array($member->getRole(), ['captain', 'manager'])) {
            throw new \Exception("Vous n'avez pas la permission d'inviter des joueurs.");
        }

        // Vérifier que l'email n'est pas déjà membre
        $user = $this->userManager->findByEmail($email);
        if ($user && $this->teamManager->isMember($teamId, $user->getId())) {
            throw new \Exception("Cet utilisateur est déjà membre de l'équipe.");
        }

        // Vérifier qu'une invitation n'existe pas déjà
        if ($this->teamManager->invitationExists($teamId, $email)) {
            throw new \Exception("Une invitation a déjà été envoyée à cet email.");
        }

        // Générer un token pour le lien direct
        $token = bin2hex(random_bytes(32));
        $expiresAt = (new \DateTime())->modify('+24 hours');

        // Créer l'invitation (sans code de vérification pour l'instant)
        $invitation = new TeamInvitation(
            $teamId,
            $invitedBy,
            $user ? $user->getId() : null,
            $email,
            $token,
            null, // verification_code
            "pending",
            new \DateTime(),
            $expiresAt
        );

        if (!$this->teamManager->createInvitation($invitation)) {
            throw new \Exception("Erreur lors de l'envoi de l'invitation.");
        }

        // Envoyer l'email d'invitation
        $teamName = $team->getName();
        $subject = "Invitation à rejoindre l'équipe $teamName sur BeyondFog";
        $body = "
            <h2>Invitation Beyond Fog</h2>

            <p>Bonjour,</p>

            <p>
            Vous avez été invité à rejoindre l'équipe
            <strong>{$teamName}</strong>.
            </p>

            <p>
            Connectez-vous à votre compte puis cliquez sur la
            cloche de notifications pour accepter ou refuser
            l'invitation.
            </p>

            <p>
            À bientôt sur Beyond Fog.
            </p>
            ";

        Mailer::sendEmail(
            $email,
            $subject,
            $body,
            "Vous avez été invité à rejoindre l'équipe {$teamName}."
        );

        // Notification si l'utilisateur existe
        if ($user) {
            $notificationManager = new \Managers\NotificationManager();
            $notificationManager->create(new \Models\Notification(
                $user->getId(),
                'team_invite',
                'Nouvelle invitation',
                "Vous avez été invité à rejoindre l'équipe {$teamName}.",
                json_encode(['team_id' => $teamId, 'invitation_id' => $invitation->getId()])
            ));
        }

        $invitedByUser = $this->userManager->findById($invitedBy);
        $invitedByUsername = $invitedByUser ? $invitedByUser->getUsername() : 'Un membre';
        $activityManager = new \Managers\TeamActivityManager();
        $activityManager->log($teamId, $invitedBy, 'member_invite', "{$invitedByUsername} a invité {$email} à rejoindre l'équipe.");
        
        return [
            'team_id' => $teamId,
            'email' => $email,
            'token' => $token,
            'invited_by' => $invitedBy,
            'created_at' => (new \DateTime())->format('Y-m-d H:i:s')
        ];
    }

    /**
     * Obtenir les invitations en attente pour un utilisateur (par email)
     */
    public function getPendingInvitations(int $userId): array
    {
        $user = $this->userManager->findById($userId);
        if (!$user) {
            return [];
        }
        return $this->teamManager->findPendingInvitationsByEmail($user->getEmail());
    }

    /**
     * Demander à accepter une invitation (génère le code et envoie l'email)
     */
    public function requestAcceptInvitation(int $userId, int $invitationId): void
    {
        $invitation = $this->teamManager->findInvitationById($invitationId);
        if (!$invitation || $invitation->getStatus() !== 'pending') {
            throw new \Exception("Invitation introuvable ou déjà traitée.");
        }

        $user = $this->userManager->findById($userId);
        if (!$user || $user->getEmail() !== $invitation->getEmail()) {
            throw new \Exception("Vous ne pouvez pas accepter cette invitation.");
        }

        // Générer un code à 6 chiffres
        $code = sprintf("%06d", mt_rand(1, 999999));
        $invitation->setVerification_code($code);

        // Mettre à jour l'invitation
        $this->teamManager->updateInvitation($invitation);

        // Envoyer l'e-mail
        if (!Mailer::sendVerificationCode($user->getEmail(), $code, $user->getUsername())) {
            throw new \Exception("Erreur lors de l'envoi de l'e-mail de vérification.");
        }
    }

    /**
     * Accepter une invitation en fournissant le code
     */
    public function acceptInvitation(int $userId, int $invitationId, string $code): void
    {
        $invitation = $this->teamManager->findInvitationById($invitationId);
        if (!$invitation || $invitation->getStatus() !== 'pending') {
            throw new \Exception("Invitation non trouvée ou expirée.");
        }

        $user = $this->userManager->findById($userId);
        if (!$user || $user->getEmail() !== $invitation->getEmail()) {
            throw new \Exception("Cette invitation n'est pas pour votre compte.");
        }

        if ($invitation->getVerification_code() !== $code) {
            throw new \Exception("Code de vérification incorrect.");
        }

        // Ajouter l'utilisateur à l'équipe
        $member = new TeamMember(
            $invitation->getTeam_id(),
            $userId,
            'member',
            new \DateTime()
        );
        $this->teamManager->addMember($member);

        // Marquer l'invitation comme acceptée
        $this->teamManager->acceptInvitation($invitation);

        $activityManager = new \Managers\TeamActivityManager();
        $activityManager->log($invitation->getTeam_id(), $userId, 'member_join', "{$user->getUsername()} a rejoint l'équipe.");
    }

    /**
     * Refuser une invitation
     */
    public function declineInvitation(int $userId, int $invitationId): void
    {
        $invitation = $this->teamManager->findInvitationById($invitationId);
        if (!$invitation || $invitation->getStatus() !== 'pending') {
            throw new \Exception("Invitation non trouvée ou déjà traitée.");
        }

        $user = $this->userManager->findById($userId);
        if (!$user || $user->getEmail() !== $invitation->getEmail()) {
            throw new \Exception("Vous ne pouvez pas refuser cette invitation.");
        }

        $this->teamManager->deleteInvitation($invitationId);
    }

    /**
     * Obtenir les équipes d'un utilisateur
     */
    public function getUserTeams(int $userId): array
    {
        return $this->teamManager->findTeamsByUser($userId);
    }

    /**
     * Admin: Lister toutes les équipes
     */
    public function getAllTeams(): array
    {
        return $this->teamManager->findAll();
    }

    /**
     * Admin: Supprimer une équipe
     */
    public function deleteTeam(int $teamId): void
    {
        $this->teamManager->delete($teamId);
    }

    /**
     * Obtenir toutes les équipes (public)
     */
    public function getPublicTeams(string $search = ''): array
    {
        return $this->teamManager->findAll($search);
    }

    /**
     * Modifier une équipe
     */
    public function updateTeam(int $userId, int $teamId, string $name, ?string $description): Team
    {
        $team = $this->teamManager->findById($teamId);
        if (!$team) {
            throw new \Exception("Équipe non trouvée.");
        }

        $member = $this->teamManager->getMember($teamId, $userId);
        if (!$member || $member->getRole() !== 'captain') {
            throw new \Exception("Seul le capitaine peut modifier l'équipe.");
        }

        // Vérifier si le nom est pris par une autre équipe
        $existing = $this->teamManager->findByName($name);
        if ($existing && $existing->getId() !== $teamId) {
            throw new \Exception("Ce nom d'équipe est déjà utilisé.");
        }

        $team->setName($name);
        $team->setDescription($description);

        if (!$this->teamManager->update($team)) {
            throw new \Exception("Erreur lors de la mise à jour de l'équipe.");
        }

        $user = $this->userManager->findById($userId);
        $username = $user ? $user->getUsername() : 'Le capitaine';
        $activityManager = new \Managers\TeamActivityManager();
        $activityManager->log($teamId, $userId, 'team_update', "L'équipe a été mise à jour par {$username}.");

        return $team;
    }

    /**
     * Retirer un membre
     */
    public function removeMember(int $currentUserId, int $teamId, int $targetUserId): void
    {
        $team = $this->teamManager->findById($teamId);
        if (!$team) {
            throw new \Exception("Équipe non trouvée.");
        }

        if ($currentUserId !== $targetUserId) {
            $member = $this->teamManager->getMember($teamId, $currentUserId);
            if (!$member || $member->getRole() !== 'captain') {
                throw new \Exception("Seul le capitaine peut retirer d'autres membres.");
            }
        }

        if ($team->getOwner_id() === $targetUserId) {
            throw new \Exception("Le capitaine ne peut pas quitter l'équipe sans la dissoudre.");
        }

        $this->teamManager->removeMember($teamId, $targetUserId);

        $targetUser = $this->userManager->findById($targetUserId);
        $targetUsername = $targetUser ? $targetUser->getUsername() : 'Un joueur';
        
        $activityManager = new \Managers\TeamActivityManager();
        if ($currentUserId === $targetUserId) {
            $activityManager->log($teamId, $currentUserId, 'member_leave', "{$targetUsername} a quitté l'équipe.");
        } else {
            $currentUser = $this->userManager->findById($currentUserId);
            $currentUsername = $currentUser ? $currentUser->getUsername() : 'Le capitaine';
            $activityManager->log($teamId, $currentUserId, 'member_leave', "{$targetUsername} a été retiré de l'équipe par {$currentUsername}.");
        }
    }
}