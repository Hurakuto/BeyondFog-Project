<?php

namespace Managers;

use Models\Character;

class CharacterManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Character $char): ?Character
    {
        $query = $this->db->prepare('INSERT INTO characters (name, role, icon) VALUES (:name, :role, :icon)');
        $success = $query->execute([
            'name' => $char->getName(),
            'role' => $char->getRole(),
            'icon' => $char->getIcon()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Character
    {
        $query = $this->db->prepare('SELECT * FROM characters WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Character(
                $item['name'],
                $item['role'],
                $item['icon'],
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM characters');
        $query->execute();
        $items = $query->fetchAll();

        $chars = [];
        if ($items) {
            foreach ($items as $item) {
                $chars[] = new Character(
                    $item['name'],
                    $item['role'],
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $chars;
    }

    public function findByRole(string $role): array
    {
        $query = $this->db->prepare('SELECT * FROM characters WHERE role = :role');
        $query->execute(['role' => $role]);
        $items = $query->fetchAll();

        $chars = [];
        if ($items) {
            foreach ($items as $item) {
                $chars[] = new Character(
                    $item['name'],
                    $item['role'],
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $chars;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM characters WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
