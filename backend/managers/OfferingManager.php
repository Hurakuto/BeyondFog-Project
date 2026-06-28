<?php

namespace Managers;

use Models\Offering;

class OfferingManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Offering $offering): ?Offering
    {
        $query = $this->db->prepare('INSERT INTO offerings (name, description, role, icon) VALUES (:name, :description, :role, :icon)');
        $success = $query->execute([
            'name' => $offering->getName(),
            'description' => $offering->getDescription(),
            'role' => $offering->getRole(),
            'icon' => $offering->getIcon()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Offering
    {
        $query = $this->db->prepare('SELECT * FROM offerings WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            return new Offering(
                $item['name'],
                $item['description'],
                $item['role'],
                $item['icon'],
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM offerings');
        $query->execute();
        $items = $query->fetchAll();

        $list = [];
        if ($items) {
            foreach ($items as $item) {
                $list[] = new Offering(
                    $item['name'],
                    $item['description'],
                    $item['role'],
                    $item['icon'],
                    (int)$item['id']
                );
            }
        }
        return $list;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM offerings WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
