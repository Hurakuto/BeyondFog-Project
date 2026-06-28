<?php

namespace Managers;

use Models\Notification;
use DateTime;

class NotificationManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Notification $n): bool
    {
        $query = $this->db->prepare('
            INSERT INTO notifications (user_id, type, title, message, data, is_read, created_at)
            VALUES (:user_id, :type, :title, :message, :data, :is_read, :created_at)
        ');
        return $query->execute([
            'user_id' => $n->getUser_id(),
            'type' => $n->getType(),
            'title' => $n->getTitle(),
            'message' => $n->getMessage(),
            'data' => $n->getData(),
            'is_read' => $n->isRead() ? 1 : 0,
            'created_at' => $n->getCreated_at()->format('Y-m-d H:i:s')
        ]);
    }

    public function findByUserId(int $userId, int $limit = 20): array
    {
        $query = $this->db->prepare('
            SELECT * FROM notifications 
            WHERE user_id = :user_id 
            ORDER BY created_at DESC 
            LIMIT :limit
        ');
        $query->bindValue(':user_id', $userId, \PDO::PARAM_INT);
        $query->bindValue(':limit', $limit, \PDO::PARAM_INT);
        $query->execute();
        
        $items = $query->fetchAll();
        $notifications = [];
        
        if ($items) {
            foreach ($items as $item) {
                $notifications[] = new Notification(
                    (int)$item['user_id'],
                    $item['type'],
                    $item['title'],
                    $item['message'],
                    $item['data'],
                    (bool)$item['is_read'],
                    new DateTime($item['created_at']),
                    (int)$item['id']
                );
            }
        }
        
        return $notifications;
    }

    public function countUnread(int $userId): int
    {
        $query = $this->db->prepare('SELECT COUNT(*) FROM notifications WHERE user_id = :user_id AND is_read = 0');
        $query->execute(['user_id' => $userId]);
        return (int)$query->fetchColumn();
    }

    public function markAsRead(int $id, int $userId): bool
    {
        $query = $this->db->prepare('UPDATE notifications SET is_read = 1 WHERE id = :id AND user_id = :user_id');
        return $query->execute([
            'id' => $id,
            'user_id' => $userId
        ]);
    }

    public function markAllAsRead(int $userId): bool
    {
        $query = $this->db->prepare('UPDATE notifications SET is_read = 1 WHERE user_id = :user_id AND is_read = 0');
        return $query->execute([
            'user_id' => $userId
        ]);
    }
}
