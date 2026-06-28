<?php

namespace Managers;

use Models\ItemType;

class ItemTypeManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(ItemType $itemType): ?ItemType
    {
        $query = $this->db->prepare('INSERT INTO item_types (name) VALUES (:name)');
        $success = $query->execute([
            'name' => $itemType->getName()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?ItemType
    {
        $query = $this->db->prepare('SELECT * FROM item_types WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new ItemType(
                $item['name'],
                (int)$item['id']
            );
        }
        return null;
    }

    public function findByName(string $name): ?ItemType
    {
        $query = $this->db->prepare('SELECT * FROM item_types WHERE name = :name');
        $query->execute(['name' => $name]);
        $item = $query->fetch();

        if ($item) {
            return new ItemType(
                $item['name'],
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM item_types ORDER BY name ASC');
        $query->execute();
        $items = $query->fetchAll();

        $list = [];
        if ($items) {
            foreach ($items as $item) {
                $list[] = new ItemType(
                    $item['name'],
                    (int)$item['id']
                );
            }
        }
        return $list;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM item_types WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
