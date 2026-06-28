<?php

namespace Managers;

use Models\Perk;

class PerkManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(Perk $perk): ?Perk
    {
        $query = $this->db->prepare('INSERT INTO perks (name, description, category, icon) VALUES (:name, :description, :category, :icon)');
        $success = $query->execute([
            'name' => $perk->getName(),
            'description' => $perk->getDescription(),
            'category' => $perk->getCategory(),
            'icon' => $perk->getIcon()
        ]);

        if ($success) {
            $id = $this->db->lastInsertId();
            $tags = $perk->getTags();
            if (!empty($tags)) {
                $tagQuery = $this->db->prepare('INSERT IGNORE INTO perk_tags (perk_id, tag) VALUES (:perk_id, :tag)');
                foreach ($tags as $tag) {
                    $tagQuery->execute(['perk_id' => $id, 'tag' => $tag]);
                }
            }
            return $this->findById((int)$id);
        }
        return null;
    }

    public function findById(int $id): ?Perk
    {
        $query = $this->db->prepare('SELECT * FROM perks WHERE id = :id');
        $query->execute(['id' => $id]);
        $item = $query->fetch();

        if ($item) {
            $tagsQuery = $this->db->prepare('SELECT tag FROM perk_tags WHERE perk_id = :perk_id');
            $tagsQuery->execute(['perk_id' => $id]);
            $tags = $tagsQuery->fetchAll(\PDO::FETCH_COLUMN);

            return new Perk(
                $item['name'],
                $item['description'],
                $item['category'],
                $item['icon'],
                (int)$item['id'],
                $tags
            );
        }
        return null;
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM perks');
        $query->execute();
        $items = $query->fetchAll();

        $tagsQuery = $this->db->prepare('SELECT perk_id, tag FROM perk_tags');
        $tagsQuery->execute();
        $allTags = $tagsQuery->fetchAll();
        $tagsByPerk = [];
        foreach ($allTags as $tagRow) {
            $tagsByPerk[$tagRow['perk_id']][] = $tagRow['tag'];
        }

        $list = [];
        if ($items) {
            foreach ($items as $item) {
                $list[] = new Perk(
                    $item['name'],
                    $item['description'],
                    $item['category'],
                    $item['icon'],
                    (int)$item['id'],
                    $tagsByPerk[$item['id']] ?? []
                );
            }
        }
        return $list;
    }

    public function findByCategory(string $category): array
    {
        $query = $this->db->prepare('SELECT * FROM perks WHERE category = :category');
        $query->execute(['category' => $category]);
        $items = $query->fetchAll();

        $tagsQuery = $this->db->prepare('SELECT pt.perk_id, pt.tag FROM perk_tags pt JOIN perks p ON p.id = pt.perk_id WHERE p.category = :category');
        $tagsQuery->execute(['category' => $category]);
        $allTags = $tagsQuery->fetchAll();
        $tagsByPerk = [];
        foreach ($allTags as $tagRow) {
            $tagsByPerk[$tagRow['perk_id']][] = $tagRow['tag'];
        }

        $list = [];
        if ($items) {
            foreach ($items as $item) {
                $list[] = new Perk(
                    $item['name'],
                    $item['description'],
                    $item['category'],
                    $item['icon'],
                    (int)$item['id'],
                    $tagsByPerk[$item['id']] ?? []
                );
            }
        }
        return $list;
    }

    public function delete(int $id): bool
    {
        $query = $this->db->prepare('DELETE FROM perks WHERE id = :id');
        return $query->execute(['id' => $id]);
    }
}
