<?php
namespace Managers;

use DateTime;
use PDO;

class TeamActivityManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
        $this->initializeTable();
    }

    private function initializeTable(): void
    {
        $sql = "CREATE TABLE IF NOT EXISTS `team_activities` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `team_id` int(11) NOT NULL,
            `user_id` int(11) DEFAULT NULL,
            `activity_type` varchar(50) NOT NULL,
            `description` varchar(255) NOT NULL,
            `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
            PRIMARY KEY (`id`),
            FOREIGN KEY (`team_id`) REFERENCES `teams`(`id`) ON DELETE CASCADE,
            FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;";
        $this->db->exec($sql);
    }

    public function log(int $teamId, ?int $userId, string $type, string $description): bool
    {
        $query = $this->db->prepare('INSERT INTO team_activities (team_id, user_id, activity_type, description, created_at) VALUES (:team_id, :user_id, :activity_type, :description, :created_at)');
        return $query->execute([
            'team_id' => $teamId,
            'user_id' => $userId,
            'activity_type' => $type,
            'description' => $description,
            'created_at' => (new DateTime())->format('Y-m-d H:i:s')
        ]);
    }

    public function findByTeamId(int $teamId, int $limit = 20): array
    {
        $query = $this->db->prepare('
            SELECT ta.*, u.username 
            FROM team_activities ta 
            LEFT JOIN users u ON ta.user_id = u.id 
            WHERE ta.team_id = :team_id 
            ORDER BY ta.created_at DESC 
            LIMIT :limit
        ');
        $query->bindValue(':team_id', $teamId, PDO::PARAM_INT);
        $query->bindValue(':limit', $limit, PDO::PARAM_INT);
        $query->execute();
        return $query->fetchAll(PDO::FETCH_ASSOC) ?: [];
    }
}
