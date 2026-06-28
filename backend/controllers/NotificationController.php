<?php

namespace Controllers;

use Managers\NotificationManager;
use Middleware\AuthMiddleware;

class NotificationController extends AbstractController
{
    private NotificationManager $notificationManager;

    public function __construct()
    {
        $this->notificationManager = new NotificationManager();
    }

    public function getNotifications()
    {
        $userId = AuthMiddleware::requireLogin();
        
        $notifications = $this->notificationManager->findByUserId($userId);
        $unreadCount = $this->notificationManager->countUnread($userId);
        
        return $this->json([
            'notifications' => array_map(fn($n) => $n->toArray(), $notifications),
            'unread_count' => $unreadCount
        ], 200);
    }

    public function getUnreadCount()
    {
        $userId = AuthMiddleware::requireLogin();
        $count = $this->notificationManager->countUnread($userId);
        
        return $this->json(['unread_count' => $count], 200);
    }

    public function markRead($params)
    {
        $userId = AuthMiddleware::requireLogin();
        
        if (!isset($params['id'])) {
            return $this->json(['error' => 'ID manquant'], 400);
        }
        
        $id = (int)$params['id'];
        $success = $this->notificationManager->markAsRead($id, $userId);
        
        if ($success) {
            return $this->json(['message' => 'Notification marquée comme lue'], 200);
        }
        
        return $this->json(['error' => 'Erreur lors de la mise à jour'], 500);
    }

    public function markAllRead()
    {
        $userId = AuthMiddleware::requireLogin();
        
        $success = $this->notificationManager->markAllAsRead($userId);
        
        if ($success) {
            return $this->json(['message' => 'Toutes les notifications ont été marquées comme lues'], 200);
        }
        
        return $this->json(['error' => 'Erreur lors de la mise à jour'], 500);
    }
}
