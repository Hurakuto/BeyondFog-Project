<?php

namespace Managers;

use Models\TeamMember;
use DateTime;

class TeamMemberManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(TeamMember $member): bool
    {
        $query = $this->db->prepare('INSERT INTO team_members (team_id, user_id, team_role, joined_at) VALUES (:team_id, :user_id, :team_role, :joined_at)');
        return $query->execute([
            'team_id' => $member->getTeam_id(),
            'user_id' => $member->getUser_id(),
            'team_role' => $member->getRole(),
            'joined_at' => $member->getJoined_at()->format('Y-m-d H:i:s')
        ]);
    }

    public function update(TeamMember $member): bool
    {
        $query = $this->db->prepare('UPDATE team_members SET team_role = :team_role WHERE team_id = :team_id AND user_id = :user_id');
        return $query->execute([
            'team_role' => $member->getRole(),
            'team_id' => $member->getTeam_id(),
            'user_id' => $member->getUser_id()
        ]);
    }

    public function delete(int $teamId, int $userId): bool
    {
        $query = $this->db->prepare('DELETE FROM team_members WHERE team_id = :team_id AND user_id = :user_id');
        return $query->execute([
            'team_id' => $teamId,
            'user_id' => $userId
        ]);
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

    public function findByTeamId(int $teamId): array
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
                    new DateTime($item['joined_at'])
                );
            }
        }
        return $members;
    }
}
