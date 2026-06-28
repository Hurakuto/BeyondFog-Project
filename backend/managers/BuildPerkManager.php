<?php

namespace Managers;

use Models\BuildPerk;

class BuildPerkManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(BuildPerk $bp): bool
    {
        $query = $this->db->prepare('INSERT INTO build_perks (build_id, perk_id) VALUES (:build_id, :perk_id)');
        return $query->execute([
            'build_id' => $bp->getBuild_id(),
            'perk_id' => $bp->getPerk_id()
        ]);
    }

    public function delete(int $buildId, int $perkId): bool
    {
        $query = $this->db->prepare('DELETE FROM build_perks WHERE build_id = :build_id AND perk_id = :perk_id');
        return $query->execute([
            'build_id' => $buildId,
            'perk_id' => $perkId
        ]);
    }

    public function removeAllPerksFromBuild(int $buildId): bool
    {
        $query = $this->db->prepare('DELETE FROM build_perks WHERE build_id = :build_id');
        return $query->execute([
            'build_id' => $buildId
        ]);
    }

    public function findByBuildId(int $buildId): array
    {
        $query = $this->db->prepare('SELECT * FROM build_perks WHERE build_id = :build_id');
        $query->execute(['build_id' => $buildId]);
        $items = $query->fetchAll();

        $relations = [];
        if ($items) {
            foreach ($items as $item) {
                $relations[] = new BuildPerk(
                    (int)$item['build_id'],
                    (int)$item['perk_id']
                );
            }
        }
        return $relations;
    }
}
