<?php

namespace Managers;

use Models\Team;
use Models\TeamMember;
use Models\TeamInvitation;
use DateTime;

class TeamManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
        $this->updateExpiredInvitations();
    }

    public function updateExpiredInvitations(): void
    {
        $query = $this->db->prepare("DELETE FROM team_invitations WHERE expires_at IS NOT NULL AND expires_at < NOW()");
        $query->execute();
    }

    // ===== TEAM CRUD =====

    public function create(Team $team): ?Team
    {
        $query = $this->db->prepare('INSERT INTO teams (name, description, logo, owner_id, created_at) VALUES (:name, :description, :logo, :owner_id, :created_at)');
        $success = $query->execute([
            'name' => $team->getName(),
            'description' => $team->getDescription(),
            'logo' => $team->getLogo() ?: 'default_team.png',
            'owner_id' => $team->getOwner_id(),
            'created_at' => $team->getCreated_at()->format('Y-m-d H:i:s')
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Team
    {
        $query = $this->db->prepare('SELECT * FROM teams WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Team(
                $item['name'],
                $item['description'],
                $item['logo'],
                (int)$item['owner_id'],
                new DateTime($item['created_at']),
                (int)$item['id']
            );
        }
        return null;
    }

    public function findByName(string $name): ?Team
    {
        $query = $this->db->prepare('SELECT * FROM teams WHERE name = :name');
        $query->execute(['name' => $name]);
        $item = $query->fetch();

        if ($item) {
            return new Team(
                $item['name'],
                $item['description'],
                $item['logo'],
                (int)$item['owner_id'],
                new DateTime($item['created_at']),
                (int)$item['id']
            );
        }
        return null;
    }

    public function findTeamsByUser(int $userId): array
    {
        $query = $this->db->prepare('SELECT t.*, (SELECT COUNT(*) FROM team_members WHERE team_id = t.id) as member_count FROM teams t JOIN team_members tm ON t.id = tm.team_id WHERE tm.user_id = :user_id');
        $query->execute(['user_id' => $userId]);
        $items = $query->fetchAll();

        // Returning as raw arrays for JSON encoding
        return $items ?: [];
    }

    public function findAll(string $search = ''): array
    {
        $sql = 'SELECT t.*, u.username as owner_name, (SELECT COUNT(*) FROM team_members WHERE team_id = t.id) as member_count FROM teams t JOIN users u ON t.owner_id = u.id';
        $params = [];
        if ($search !== '') {
            $sql .= ' WHERE (t.name LIKE :search OR t.description LIKE :search)';
            $params['search'] = '%' . $search . '%';
        }
        $sql .= ' ORDER BY t.created_at DESC';
        $query = $this->db->prepare($sql);
        $query->execute($params);
        return $query->fetchAll() ?: [];
    }

    public function update(Team $team): bool
    {
        $query = $this->db->prepare('UPDATE teams SET name = :name, description = :description, logo = :logo, owner_id = :owner_id WHERE id = :id');
        return $query->execute([
            'name' => $team->getName(),
            'description' => $team->getDescription(),
            'logo' => $team->getLogo(),
            'owner_id' => $team->getOwner_id(),
            'id' => $team->getId()
        ]);
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM teams WHERE id = :id');
        return $query->execute(['id' => $id]);
    }

    // ===== TEAM MEMBERSHIP =====

    public function addMember(TeamMember $member): bool
    {
        $query = $this->db->prepare('INSERT INTO team_members (team_id, user_id, team_role, joined_at) VALUES (:team_id, :user_id, :team_role, :joined_at)');
        return $query->execute([
            'team_id' => $member->getTeam_id(),
            'user_id' => $member->getUser_id(),
            'team_role' => $member->getRole(),
            'joined_at' => $member->getJoined_at()->format('Y-m-d H:i:s')
        ]);
    }

    public function removeMember(int $teamId, int $userId): bool
    {
        $query = $this->db->prepare('DELETE FROM team_members WHERE team_id = :team_id AND user_id = :user_id');
        return $query->execute([
            'team_id' => $teamId,
            'user_id' => $userId
        ]);
    }

    public function getMember(int $teamId, int $userId): ?TeamMember
    {
        $query = $this->db->prepare('SELECT * FROM team_members WHERE team_id = :team_id AND user_id = :user_id');
        $query->execute([
            'team_id' => $teamId,
            'user_id' => $userId
        ]);
        $item = $query->fetch();
        if ($item) {
            return new TeamMember(
                (int)$item['team_id'],
                (int)$item['user_id'],
                $item['team_role'],
                new \DateTime($item['joined_at'])
            );
        }
        return null;
    }

    public function isMember(int $teamId, int $userId): bool
    {
        $query = $this->db->prepare('SELECT COUNT(*) FROM team_members WHERE team_id = :team_id AND user_id = :user_id');
        $query->execute([
            'team_id' => $teamId,
            'user_id' => $userId
        ]);
        return (int)$query->fetchColumn() > 0;
    }

    public function findMembers(int $teamId): array
    {
        $query = $this->db->prepare('SELECT * FROM team_members WHERE team_id = :team_id');
        $query->execute(['team_id' => $teamId]);
        $items = $query->fetchAll();

        $members = [];
        if ($items) {
            foreach ($items as $item) {
                $members[] = new TeamMember(
                    (int)$item['team_id'],
                    (int)$item['user_id'],
                    $item['team_role'],
                    new \DateTime($item['joined_at'])
                );
            }
        }
        return $members;
    }

    // ===== TEAM INVITATIONS =====

    public function createInvitation(TeamInvitation $invitation): bool
    {
        $query = $this->db->prepare('INSERT INTO team_invitations (team_id, sender_id, receiver_id, email, token, verification_code, status, created_at, expires_at) VALUES (:team_id, :sender_id, :receiver_id, :email, :token, :verification_code, :status, :created_at, :expires_at)');
        return $query->execute([
            'team_id' => $invitation->getTeam_id(),
            'sender_id' => $invitation->getSender_id(),
            'receiver_id' => $invitation->getReceiver_id() ?: null,
            'email' => $invitation->getEmail(),
            'token' => $invitation->getToken(),
            'verification_code' => $invitation->getVerification_code(),
            'status' => $invitation->getStatus(),
            'created_at' => $invitation->getCreated_at()->format('Y-m-d H:i:s'),
            'expires_at' => $invitation->getExpires_at() ? $invitation->getExpires_at()->format('Y-m-d H:i:s') : null
        ]);
    }

    public function findInvitationByToken(string $token): ?TeamInvitation
    {
        $query = $this->db->prepare('SELECT * FROM team_invitations WHERE token = :token');
        $query->execute(['token' => $token]);
        $item = $query->fetch();

        if ($item) {
            return new TeamInvitation(
                (int)$item['team_id'],
                (int)$item['sender_id'],
                $item['receiver_id'] ? (int)$item['receiver_id'] : null,
                $item['email'],
                $item['token'],
                $item['verification_code'],
                $item['status'],
                new DateTime($item['created_at']),
                $item['expires_at'] ? new DateTime($item['expires_at']) : null,
                (int)$item['id']
            );
        }
        return null;
    }

    public function updateInvitation(TeamInvitation $invitation): bool
    {
        $query = $this->db->prepare('UPDATE team_invitations SET status = :status, verification_code = :verification_code WHERE id = :id');
        return $query->execute([
            'status' => $invitation->getStatus(),
            'verification_code' => $invitation->getVerification_code(),
            'id' => $invitation->getId()
        ]);
    }

    public function findPendingInvitationsByEmail(string $email): array
    {
        $query = $this->db->prepare('SELECT ti.*, t.name as team_name, u.username as sender_name FROM team_invitations ti JOIN teams t ON ti.team_id = t.id JOIN users u ON ti.sender_id = u.id WHERE ti.email = :email AND ti.status = "pending"');
        $query->execute(['email' => $email]);
        $items = $query->fetchAll();

        // On retourne des tableaux associatifs pour plus de facilité avec le JSON
        return $items ?: [];
    }

    public function findInvitationById(int $id): ?TeamInvitation
    {
        $query = $this->db->prepare('SELECT * FROM team_invitations WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new TeamInvitation(
                (int)$item['team_id'],
                (int)$item['sender_id'],
                $item['receiver_id'] ? (int)$item['receiver_id'] : null,
                $item['email'],
                $item['token'],
                $item['verification_code'],
                $item['status'],
                new DateTime($item['created_at']),
                $item['expires_at'] ? new DateTime($item['expires_at']) : null,
                (int)$item['id']
            );
        }
        return null;
    }

    public function invitationExists(int $teamId, string $email): bool
    {
        $query = $this->db->prepare('SELECT COUNT(*) FROM team_invitations WHERE team_id = :team_id AND email = :email AND status = "pending"');
        $query->execute([
            'team_id' => $teamId,
            'email' => $email
        ]);
        return (int)$query->fetchColumn() > 0;
    }

    public function deleteInvitation(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM team_invitations WHERE id = :id');
        return $query->execute(['id' => $id]);
    }

    public function acceptInvitation(TeamInvitation $invitation): bool
    {
        return $this->deleteInvitation($invitation->getId());
    }
}
