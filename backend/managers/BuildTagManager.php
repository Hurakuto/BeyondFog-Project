<?php

namespace Managers;

use PDO;

class BuildTagManager extends AbstractManager {
    public function __construct() {
        parent::__construct();
    }

    public function addTagToBuild(int $buildId, int $tagId): bool {
        $query = $this->db->prepare('INSERT IGNORE INTO build_tags (build_id, tag_id) VALUES (:build_id, :tag_id)');
        return $query->execute([
            'build_id' => $buildId,
            'tag_id' => $tagId
        ]);
    }

    public function removeTagFromBuild(int $buildId, int $tagId): bool {
        $query = $this->db->prepare('DELETE FROM build_tags WHERE build_id = :build_id AND tag_id = :tag_id');
        return $query->execute([
            'build_id' => $buildId,
            'tag_id' => $tagId
        ]);
    }

    public function removeAllTagsFromBuild(int $buildId): bool {
        $query = $this->db->prepare('DELETE FROM build_tags WHERE build_id = :build_id');
        return $query->execute([
            'build_id' => $buildId
        ]);
    }

    public function findTagsByBuildId(int $buildId): array {
        $query = $this->db->prepare('
            SELECT t.* FROM tags t
            JOIN build_tags bt ON t.id = bt.tag_id
            WHERE bt.build_id = :build_id
            ORDER BY t.name ASC
        ');
        $query->execute(['build_id' => $buildId]);
        $results = $query->fetchAll(PDO::FETCH_ASSOC);

        $tags = [];
        foreach ($results as $result) {
            $tags[] = new \Models\Tag(
                $result['name'],
                $result['created_at'],
                $result['id']
            );
        }

        return $tags;
    }
}
