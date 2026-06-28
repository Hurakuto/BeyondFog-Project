<?php

namespace Managers;

use Models\TeamInvitation;
use DateTime;

class TeamInvitationManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(TeamInvitation $invitation): bool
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

    public function findById(int $id): ?TeamInvitation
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

    public function findByToken(string $token): ?TeamInvitation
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

    public function update(TeamInvitation $invitation): bool
    {
        $query = $this->db->prepare('UPDATE team_invitations SET status = :status, verification_code = :verification_code WHERE id = :id');
        return $query->execute([
            'status' => $invitation->getStatus(),
            'verification_code' => $invitation->getVerification_code(),
            'id' => $invitation->getId()
        ]);
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM team_invitations WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
