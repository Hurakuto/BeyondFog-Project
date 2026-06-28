<?php

namespace Managers;

use Models\Tag;
use PDO;

class TagManager extends AbstractManager {
    public function __construct() {
        parent::__construct();
    }

    public function findAll(): array {
        $query = $this->db->prepare('SELECT * FROM tags ORDER BY name ASC');
        $query->execute();
        $results = $query->fetchAll(PDO::FETCH_ASSOC);

        $tags = [];
        foreach ($results as $result) {
            $tags[] = new Tag(
                $result['name'],
                $result['created_at'],
                $result['id'],
                $result['author'] ?? null
            );
        }

        return $tags;
    }

    public function findById(int $id): ?Tag {
        $query = $this->db->prepare('SELECT * FROM tags WHERE id = :id');
        $query->execute(['id' => $id]);
        $result = $query->fetch(PDO::FETCH_ASSOC);

        if ($result) {
            return new Tag(
                $result['name'],
                $result['created_at'],
                $result['id'],
                $result['author'] ?? null
            );
        }

        return null;
    }

    public function findByName(string $name): ?Tag {
        $query = $this->db->prepare('SELECT * FROM tags WHERE name = :name');
        $query->execute(['name' => $name]);
        $result = $query->fetch(PDO::FETCH_ASSOC);

        if ($result) {
            return new Tag(
                $result['name'],
                $result['created_at'],
                $result['id'],
                $result['author'] ?? null
            );
        }

        return null;
    }

    public function create(Tag $tag): bool {
        $query = $this->db->prepare('INSERT INTO tags (name, author) VALUES (:name, :author)');
        return $query->execute([
            'name' => $tag->getName(),
            'author' => $tag->getAuthor()
        ]);
    }
}
