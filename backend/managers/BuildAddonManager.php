<?php

namespace Managers;

use Models\BuildAddon;

class BuildAddonManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }

    public function create(BuildAddon $ba): bool
    {
        $query = $this->db->prepare('INSERT INTO build_addons (build_id, addon_id) VALUES (:build_id, :addon_id)');
        return $query->execute([
            'build_id' => $ba->getBuild_id(),
            'addon_id' => $ba->getAddon_id()
        ]);
    }

    public function delete(int $buildId, int $addonId): bool
    {
        $query = $this->db->prepare('DELETE FROM build_addons WHERE build_id = :build_id AND addon_id = :addon_id');
        return $query->execute([
            'build_id' => $buildId,
            'addon_id' => $addonId
        ]);
    }

    public function removeAllAddonsFromBuild(int $buildId): bool
    {
        $query = $this->db->prepare('DELETE FROM build_addons WHERE build_id = :build_id');
        return $query->execute([
            'build_id' => $buildId
        ]);
    }

    public function findByBuildId(int $buildId): array
    {
        $query = $this->db->prepare('SELECT * FROM build_addons WHERE build_id = :build_id');
        $query->execute(['build_id' => $buildId]);
        $items = $query->fetchAll();

        $relations = [];
        if ($items) {
            foreach ($items as $item) {
                $relations[] = new BuildAddon(
                    (int)$item['build_id'],
                    (int)$item['addon_id']
                );
            }
        }
        return $relations;
    }
}
