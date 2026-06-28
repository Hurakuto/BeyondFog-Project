<?php

namespace Managers;

use Models\Addon;

class AddonManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Addon $addon): ?Addon
    {
        $query = $this->db->prepare('INSERT INTO addons (name, description, role, character_id, item_type_id, icon) VALUES (:name, :description, :role, :character_id, :item_type_id, :icon)');
        $success = $query->execute([
            'name' => $addon->getName(),
            'description' => $addon->getDescription(),
            'role' => $addon->getRole(),
            'character_id' => $addon->getCharacter_id(),
            'item_type_id' => $addon->getItem_type_id(),
            'icon' => $addon->getIcon()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Addon
    {
        $query = $this->db->prepare('SELECT * FROM addons WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Addon(
                $item['name'],
                $item['description'],
                $item['role'],
                $item['character_id'] !== null ? (int)$item['character_id'] : null,
                $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                $item['icon'],
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM addons');
        $query->execute();
        $items = $query->fetchAll();

        $addons = [];
        if ($items) {
            foreach ($items as $item) {
                $addons[] = new Addon(
                    $item['name'],
                    $item['description'],
                    $item['role'],
                    $item['character_id'] !== null ? (int)$item['character_id'] : null,
                    $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $addons;
    }

    public function findByCharacterId(int $charId): array
    {
        $query = $this->db->prepare('SELECT * FROM addons WHERE character_id = :character_id');
        $query->execute(['character_id' => $charId]);
        $items = $query->fetchAll();

        $addons = [];
        if ($items) {
            foreach ($items as $item) {
                $addons[] = new Addon(
                    $item['name'],
                    $item['description'],
                    $item['role'],
                    $item['character_id'] !== null ? (int)$item['character_id'] : null,
                    $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $addons;
    }

    public function findByItemTypeId(int $itemTypeId): array
    {
        $query = $this->db->prepare('SELECT * FROM addons WHERE item_type_id = :item_type_id');
        $query->execute(['item_type_id' => $itemTypeId]);
        $items = $query->fetchAll();

        $addons = [];
        if ($items) {
            foreach ($items as $item) {
                $addons[] = new Addon(
                    $item['name'],
                    $item['description'],
                    $item['role'],
                    $item['character_id'] !== null ? (int)$item['character_id'] : null,
                    $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $addons;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM addons WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
