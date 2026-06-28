<?php

namespace Managers;

use Models\Comment;
use DateTime;

class CommentManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Comment $comment): ?Comment
    {
        $query = $this->db->prepare('INSERT INTO comments (user_id, build_id, content, created_at) VALUES (:user_id, :build_id, :content, :created_at)');
        $success = $query->execute([
            'user_id' => $comment->getUser_id(),
            'build_id' => $comment->getBuild_id(),
            'content' => $comment->getContent(),
            'created_at' => $comment->getCreated_at()->format('Y-m-d H:i:s')
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Comment
    {
        $query = $this->db->prepare('SELECT * FROM comments WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Comment(
                (int)$item['user_id'],
                (int)$item['build_id'],
                $item['content'],
                new DateTime($item['created_at']),
                (int)$item['id']
            );
        }
        return null;
    }

    public function findByBuildId(int $buildId): array
    {
        $query = $this->db->prepare('SELECT * FROM comments WHERE build_id = :build_id ORDER BY created_at DESC');
        $query->execute(['build_id' => $buildId]);
        $items = $query->fetchAll();

        $comments = [];
        if ($items) {
            foreach ($items as $item) {
                $comments[] = new Comment(
                    (int)$item['user_id'],
                    (int)$item['build_id'],
                    $item['content'],
                    new DateTime($item['created_at']),
                    (int)$item['id']
                );
            }
        }
        return $comments;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM comments WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
