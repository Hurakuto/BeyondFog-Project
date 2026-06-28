<?php

namespace Managers;

use Models\Favorite;
use DateTime;

class FavoriteManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Favorite $fav): bool
    {
        $query = $this->db->prepare('INSERT INTO favorites (user_id, build_id, created_at) VALUES (:user_id, :build_id, :created_at)');
        return $query->execute([
            'user_id' => $fav->getUser_id(),
            'build_id' => $fav->getBuild_id(),
            'created_at' => $fav->getCreated_at()->format('Y-m-d H:i:s')
        ]);
    }

    public function delete(int $userId, int $buildId): bool
    {
        $query = $this->db->prepare('DELETE FROM favorites WHERE user_id = :user_id AND build_id = :build_id');
        return $query->execute([
            'user_id' => $userId,
            'build_id' => $buildId
        ]);
    }

    public function isFavorite(int $userId, int $buildId): bool
    {
        $query = $this->db->prepare('SELECT COUNT(*) FROM favorites WHERE user_id = :user_id AND build_id = :build_id');
        $query->execute([
            'user_id' => $userId,
            'build_id' => $buildId
        ]);
        return (int)$query->fetchColumn() > 0;
    }

    public function countByUser(int $userId): int
    {
        $query = $this->db->prepare('SELECT COUNT(*) FROM favorites WHERE user_id = :user_id');
        $query->execute(['user_id' => $userId]);
        return (int)$query->fetchColumn();
    }

    public function findUserFavorites(int $userId): array
    {
        $query = $this->db->prepare('SELECT * FROM favorites WHERE user_id = :user_id ORDER BY created_at DESC');
        $query->execute(['user_id' => $userId]);
        $items = $query->fetchAll();

        $favorites = [];
        if ($items) {
            foreach ($items as $item) {
                $favorites[] = new Favorite(
                    (int)$item['user_id'],
                    (int)$item['build_id'],
                    new DateTime($item['created_at'])
                );
            }
        }
        return $favorites;
    }

    public function findUserFavoriteBuilds(int $userId, int $limit = 5): array
    {
        $query = $this->db->prepare('
            SELECT b.* FROM favorites f
            JOIN builds b ON f.build_id = b.id
            WHERE f.user_id = :user_id
            ORDER BY f.created_at DESC
            LIMIT :limit
        ');
        $query->bindValue(':user_id', $userId, \PDO::PARAM_INT);
        $query->bindValue(':limit', $limit, \PDO::PARAM_INT);
        $query->execute();
        $items = $query->fetchAll();

        $builds = [];
        if ($items) {
            foreach ($items as $item) {
                $builds[] = new \Models\Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
        }
        return $builds;
    }
}
