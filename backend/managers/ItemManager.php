<?php

namespace Managers;

use Models\Item;

class ItemManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Item $item): ?Item
    {
        $query = $this->db->prepare('INSERT INTO items (name, description, item_type_id, icon) VALUES (:name, :description, :item_type_id, :icon)');
        $success = $query->execute([
            'name' => $item->getName(),
            'description' => $item->getDescription(),
            'item_type_id' => $item->getItem_type_id(),
            'icon' => $item->getIcon()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Item
    {
        $query = $this->db->prepare('SELECT * FROM items WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Item(
                $item['name'],
                $item['description'],
                $item['icon'],
                $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM items');
        $query->execute();
        $items = $query->fetchAll();

        $list = [];
        if ($items) {
            foreach ($items as $item) {
                $list[] = new Item(
                    $item['name'],
                    $item['description'],
                    $item['icon'],
                    $item['item_type_id'] !== null ? (int)$item['item_type_id'] : null,
                    (int)$item['id']
                );
            }
        }
        return $list;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM items WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
