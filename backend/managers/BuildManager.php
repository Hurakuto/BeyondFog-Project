<?php

namespace Managers;

use Models\Build;
use DateTime;

class BuildManager extends AbstractManager
{
    public function __construct()
    {
        parent::__construct();
    }
    
    public function create(Build $build): bool
    {
        $query = $this->db->prepare('INSERT INTO builds (user_id, team_id, title, description, visibility, build_type, character_id, item_id, offering_id, created_at, updated_at) VALUES (:user_id, :team_id, :title, :description, :visibility, :build_type, :character_id, :item_id, :offering_id, :created_at, :updated_at)');
        return $query->execute([
            "user_id"      => $build->getUser_id(),
            "team_id"      => $build->getTeam_id(),
            "title"        => $build->getTitle(),
            "description"  => $build->getDescription(),
            "visibility"   => $build->getVisibility(),
            "build_type"   => $build->getBuild_type(),
            "character_id" => $build->getCharacter_id(),
            "item_id"      => $build->getItem_id(),
            "offering_id"  => $build->getOffering_id(),
            "created_at"   => $build->getCreated_at()->format('Y-m-d H:i:s'),
            "updated_at"   => $build->getUpdated_at()->format('Y-m-d H:i:s')
        ]);
    }

    public function getLastInsertId(): int
    {
        return (int) $this->db->lastInsertId();
    }

    public function update(Build $build): bool
    {
        $query = $this->db->prepare('UPDATE builds SET user_id = :user_id, team_id = :team_id, title = :title, description = :description, visibility = :visibility, build_type = :build_type, character_id = :character_id, item_id = :item_id, offering_id = :offering_id, created_at = :created_at, updated_at = :updated_at WHERE id = :id');
        return $query->execute([
            "user_id"      => $build->getUser_id(),
            "team_id"      => $build->getTeam_id(),
            "title"        => $build->getTitle(),
            "description"  => $build->getDescription(),
            "visibility"   => $build->getVisibility(),
            "build_type"   => $build->getBuild_type(),
            "character_id" => $build->getCharacter_id(),
            "item_id"      => $build->getItem_id(),
            "offering_id"  => $build->getOffering_id(),
            "created_at"   => $build->getCreated_at()->format('Y-m-d H:i:s'),
            "updated_at"   => $build->getUpdated_at()->format('Y-m-d H:i:s'),
            "id"           => $build->getId()
        ]);
    }

    public function delete(Build $build): bool
    {
        $query = $this->db->prepare('DELETE FROM builds WHERE id = :id');
        return $query->execute(["id" => $build->getId()]);
    }

    public function findById(int $id): ?Build
    {
        $query = $this->db->prepare("SELECT * FROM builds WHERE id = :id");
        $query->execute(["id" => $id]);
        $item = $query->fetch();
        if ($item) {
            return new Build(
                (int)$item['user_id'],
                $item['team_id'] !== null ? (int)$item['team_id'] : null,
                $item['title'],
                $item["description"],
                $item["visibility"],
                $item["build_type"],
                $item["character_id"] !== null ? (int)$item["character_id"] : null,
                $item["item_id"] !== null ? (int)$item["item_id"] : null,
                $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                (int)$item['id']
            );
        }
        return null;
    }

    public function findAll(): ?array
    {
        $query = $this->db->prepare("SELECT * FROM builds");
        $query->execute();
        $items = $query->fetchAll();
        if ($items) {
            $builds = [];
            foreach ($items as $item) {
                $builds[] = new Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
            return $builds;
        }
        return null;
    }

    public function findByUserId(int $userId): ?array
    {
        $query = $this->db->prepare("SELECT * FROM builds WHERE user_id = :user_id");
        $query->execute(["user_id" => $userId]);
        $items = $query->fetchAll();
        if ($items) {
            $builds = [];
            foreach ($items as $item) {
                $builds[] = new Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
            return $builds;
        }
        return null;
    }

    public function getUserPublicBuilds(int $userId): array
    {
        $query = $this->db->prepare("SELECT * FROM builds WHERE user_id = :user_id AND visibility = 'public' ORDER BY created_at DESC");
        $query->execute(["user_id" => $userId]);
        $items = $query->fetchAll();
        $builds = [];
        if ($items) {
            foreach ($items as $item) {
                $builds[] = new Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
        }
        return $builds;
    }

    public function getUserAllBuilds(int $userId): array
    {
        $query = $this->db->prepare("SELECT * FROM builds WHERE user_id = :user_id ORDER BY created_at DESC");
        $query->execute(["user_id" => $userId]);
        $items = $query->fetchAll();
        $builds = [];
        if ($items) {
            foreach ($items as $item) {
                $builds[] = new Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
        }
        return $builds;
    }

    public function findPublic(): ?array
    {
        $query = $this->db->prepare("SELECT * FROM builds WHERE visibility = 'public'");
        $query->execute();
        $items = $query->fetchAll();
        if ($items) {
            $builds = [];
            foreach ($items as $item) {
                $builds[] = new Build(
                    (int)$item['user_id'],
                    $item['team_id'] !== null ? (int)$item['team_id'] : null,
                    $item['title'],
                    $item["description"],
                    $item["visibility"],
                    $item["build_type"],
                    $item["character_id"] !== null ? (int)$item["character_id"] : null,
                    $item["item_id"] !== null ? (int)$item["item_id"] : null,
                    $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                    new DateTime($item['created_at']),
                    new DateTime($item['updated_at']),
                    (int)$item['id']
                );
            }
            return $builds;
        }
        return null;
    }

    public function getPaginatedUserBuilds(int $userId, int $page, int $limit, ?string $search, ?string $type): array
    {
        $offset = ($page - 1) * $limit;
        $params = ["user_id" => $userId];
        $sql = "SELECT * FROM builds WHERE user_id = :user_id";
        if ($search !== null) {
            $sql .= " AND title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND build_type = :type";
            $params["type"] = $type;
        }
        $sql .= " ORDER BY created_at DESC LIMIT :limit OFFSET :offset";
        $query = $this->db->prepare($sql);
        foreach ($params as $key => $value) {
            $query->bindValue(":$key", $value);
        }
        $query->bindValue(":limit", $limit, \PDO::PARAM_INT);
        $query->bindValue(":offset", $offset, \PDO::PARAM_INT);
        $query->execute();
        $items = $query->fetchAll();
        $builds = [];
        foreach ($items as $item) {
            $builds[] = new Build(
                (int)$item['user_id'],
                $item['team_id'] !== null ? (int)$item['team_id'] : null,
                $item['title'],
                $item["description"],
                $item["visibility"],
                $item["build_type"],
                $item["character_id"] !== null ? (int)$item["character_id"] : null,
                $item["item_id"] !== null ? (int)$item["item_id"] : null,
                $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                (int)$item['id']
            );
        }
        return $builds;
    }

    public function countUserBuilds(int $userId, ?string $search, ?string $type): int
    {
        $params = ["user_id" => $userId];
        $sql = "SELECT COUNT(*) FROM builds WHERE user_id = :user_id";
        if ($search !== null) {
            $sql .= " AND title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND build_type = :type";
            $params["type"] = $type;
        }
        $query = $this->db->prepare($sql);
        $query->execute($params);
        return (int) $query->fetchColumn();
    }

    public function getPaginatedPublicBuilds(int $page, int $limit, ?string $search, ?string $type, string $sortBy = 'latest'): array
    {
        $offset = ($page - 1) * $limit;
        $params = ["visibility" => "public"];
        $sql = "SELECT b.* FROM builds b WHERE b.visibility = :visibility";
        if ($search !== null) {
            $sql .= " AND b.title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND b.build_type = :type";
            $params["type"] = $type;
        }
        if ($sortBy === 'popular') {
            $sql .= " ORDER BY (SELECT COUNT(*) FROM favorites f WHERE f.build_id = b.id) DESC, b.created_at DESC";
        } else {
            $sql .= " ORDER BY b.created_at DESC";
        }
        $sql .= " LIMIT :limit OFFSET :offset";
        $query = $this->db->prepare($sql);
        foreach ($params as $key => $value) {
            $query->bindValue(":$key", $value);
        }
        $query->bindValue(":limit", $limit, \PDO::PARAM_INT);
        $query->bindValue(":offset", $offset, \PDO::PARAM_INT);
        $query->execute();
        $items = $query->fetchAll();
        $builds = [];
        foreach ($items as $item) {
            $builds[] = new Build(
                (int)$item['user_id'],
                $item['team_id'] !== null ? (int)$item['team_id'] : null,
                $item['title'],
                $item["description"],
                $item["visibility"],
                $item["build_type"],
                $item["character_id"] !== null ? (int)$item["character_id"] : null,
                $item["item_id"] !== null ? (int)$item["item_id"] : null,
                $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                (int)$item['id']
            );
        }
        return $builds;
    }

    public function countPublicBuilds(?string $search, ?string $type): int
    {
        $params = ["visibility" => "public"];
        $sql = "SELECT COUNT(*) FROM builds WHERE visibility = :visibility";
        if ($search !== null) {
            $sql .= " AND title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND build_type = :type";
            $params["type"] = $type;
        }
        $query = $this->db->prepare($sql);
        $query->execute($params);
        return (int) $query->fetchColumn();
    }

    public function getPaginatedAllBuilds(int $page, int $limit, ?string $search, ?string $type): array
    {
        $offset = ($page - 1) * $limit;
        $params = [];
        $sql = "SELECT * FROM builds WHERE 1=1";
        if ($search !== null) {
            $sql .= " AND title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND build_type = :type";
            $params["type"] = $type;
        }
        $sql .= " ORDER BY created_at DESC LIMIT :limit OFFSET :offset";
        $query = $this->db->prepare($sql);
        foreach ($params as $key => $value) {
            $query->bindValue(":$key", $value);
        }
        $query->bindValue(":limit", $limit, \PDO::PARAM_INT);
        $query->bindValue(":offset", $offset, \PDO::PARAM_INT);
        $query->execute();
        $items = $query->fetchAll();
        $builds = [];
        foreach ($items as $item) {
            $builds[] = new Build(
                (int)$item['user_id'],
                $item['team_id'] !== null ? (int)$item['team_id'] : null,
                $item['title'],
                $item["description"],
                $item["visibility"],
                $item["build_type"],
                $item["character_id"] !== null ? (int)$item["character_id"] : null,
                $item["item_id"] !== null ? (int)$item["item_id"] : null,
                $item["offering_id"] !== null ? (int)$item["offering_id"] : null,
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                (int)$item['id']
            );
        }
        return $builds;
    }

    public function countAllBuilds(?string $search, ?string $type): int
    {
        $params = [];
        $sql = "SELECT COUNT(*) FROM builds WHERE 1=1";
        if ($search !== null) {
            $sql .= " AND title LIKE :search";
            $params["search"] = "%$search%";
        }
        if ($type !== null) {
            $sql .= " AND build_type = :type";
            $params["type"] = $type;
        }
        $query = $this->db->prepare($sql);
        $query->execute($params);
        return (int) $query->fetchColumn();
    }

    /**
     * Returns enriched build arrays for a given team, including:
     * - creator name, character, item, offering with icons
     * - perks (up to 4) with icons
     * - addons (up to 2) with icons
     */
    public function findByTeamId(int $teamId): array
    {
        $query = $this->db->prepare("
            SELECT
                b.*,
                u.username         AS creator_name,
                c.name             AS character_name,
                c.icon             AS character_icon,
                i.name             AS item_name,
                i.icon             AS item_icon,
                o.name             AS offering_name,
                o.icon             AS offering_icon
            FROM builds b
            LEFT JOIN users      u  ON b.user_id      = u.id
            LEFT JOIN characters c  ON b.character_id = c.id
            LEFT JOIN items      i  ON b.item_id      = i.id
            LEFT JOIN offerings  o  ON b.offering_id  = o.id
            WHERE b.team_id = :team_id
            ORDER BY b.created_at DESC
        ");
        $query->execute(["team_id" => $teamId]);
        $rows = $query->fetchAll();

        if (empty($rows)) {
            return [];
        }

        $buildIds = array_map(fn($r) => (int)$r['id'], $rows);
        $placeholders = implode(',', array_fill(0, count($buildIds), '?'));

        /* ── Perks ── */
        $perkQuery = $this->db->prepare("
            SELECT bp.build_id, p.id AS perk_id, p.name, p.description, p.icon, p.category
            FROM build_perks bp
            JOIN perks p ON bp.perk_id = p.id
            WHERE bp.build_id IN ($placeholders)
        ");
        $perkQuery->execute($buildIds);
        $perksMap = [];
        foreach ($perkQuery->fetchAll() as $row) {
            $perksMap[(int)$row['build_id']][] = [
                'id'          => (int)$row['perk_id'],
                'name'        => $row['name'],
                'description' => $row['description'],
                'icon'        => $row['icon'],
                'category'    => $row['category'],
            ];
        }

        /* ── Addons ── */
        $addonQuery = $this->db->prepare("
            SELECT ba.build_id, a.id AS addon_id, a.name, a.description, a.icon, a.role
            FROM build_addons ba
            JOIN addons a ON ba.addon_id = a.id
            WHERE ba.build_id IN ($placeholders)
        ");
        $addonQuery->execute($buildIds);
        $addonsMap = [];
        foreach ($addonQuery->fetchAll() as $row) {
            $addonsMap[(int)$row['build_id']][] = [
                'id'          => (int)$row['addon_id'],
                'name'        => $row['name'],
                'description' => $row['description'],
                'icon'        => $row['icon'],
                'role'        => $row['role'],
            ];
        }

        /* ── Assemble ── */
        $builds = [];
        foreach ($rows as $item) {
            $buildId = (int)$item['id'];
            $build = new Build(
                (int)$item['user_id'],
                $item['team_id'] !== null ? (int)$item['team_id'] : null,
                $item['title'],
                $item['description'],
                $item['visibility'],
                $item['build_type'],
                $item['character_id'] !== null ? (int)$item['character_id'] : null,
                $item['item_id']      !== null ? (int)$item['item_id']      : null,
                $item['offering_id']  !== null ? (int)$item['offering_id']  : null,
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                $buildId
            );

            $buildArray = $build->toArray();
            $buildArray['creator_name']    = $item['creator_name']  ?? 'Inconnu';
            $buildArray['character_name']  = $item['character_name'] ?? null;
            $buildArray['character_icon']  = $item['character_icon'] ?? null;
            $buildArray['item_name']       = $item['item_name']      ?? null;
            $buildArray['item_icon']       = $item['item_icon']      ?? null;
            $buildArray['offering_name']   = $item['offering_name']  ?? null;
            $buildArray['offering_icon']   = $item['offering_icon']  ?? null;
            $buildArray['perks']           = $perksMap[$buildId]     ?? [];
            $buildArray['addons']          = $addonsMap[$buildId]    ?? [];

            $builds[] = $buildArray;
        }

        return $builds;
    }

    /**
     * Returns enriched build arrays with perks icons and item icon.
     * Used for the homepage preview cards.
     *
     * @param array $builds Array of Build objects
     * @return array Array of associative arrays with perks and item enriched
     */
    public function enrichBuilds(array $builds): array
    {
        if (empty($builds)) return [];

        $buildIds = array_map(fn($b) => $b->getId(), $builds);
        $placeholders = implode(',', array_fill(0, count($buildIds), '?'));

        // Perks
        $perkQuery = $this->db->prepare("
            SELECT bp.build_id, p.name, p.icon, p.category
            FROM build_perks bp
            JOIN perks p ON bp.perk_id = p.id
            WHERE bp.build_id IN ($placeholders)
        ");
        $perkQuery->execute($buildIds);
        $perksMap = [];
        foreach ($perkQuery->fetchAll() as $row) {
            $perksMap[(int)$row['build_id']][] = [
                'name' => $row['name'],
                'icon' => $row['icon'],
                'category' => $row['category'],
            ];
        }

        // Items (for survivor builds only)
        $itemQuery = $this->db->prepare("
            SELECT b.id AS build_id, i.name AS item_name, i.icon AS item_icon
            FROM builds b
            JOIN items i ON b.item_id = i.id
            WHERE b.id IN ($placeholders) AND b.build_type = 'survivor' AND b.item_id IS NOT NULL
        ");
        $itemQuery->execute($buildIds);
        $itemsMap = [];
        foreach ($itemQuery->fetchAll() as $row) {
            $itemsMap[(int)$row['build_id']] = [
                'name' => $row['item_name'],
                'icon' => $row['item_icon'],
            ];
        }

        // Addons
        $addonQuery = $this->db->prepare("
            SELECT ba.build_id, a.name, a.icon
            FROM build_addons ba
            JOIN addons a ON ba.addon_id = a.id
            WHERE ba.build_id IN ($placeholders)
        ");
        $addonQuery->execute($buildIds);
        $addonsMap = [];
        foreach ($addonQuery->fetchAll() as $row) {
            $addonsMap[(int)$row['build_id']][] = [
                'name' => $row['name'],
                'icon' => $row['icon'],
            ];
        }

        // Characters
        $charQuery = $this->db->prepare("
            SELECT b.id AS build_id, c.name, c.icon
            FROM builds b
            JOIN characters c ON b.character_id = c.id
            WHERE b.id IN ($placeholders) AND b.character_id IS NOT NULL
        ");
        $charQuery->execute($buildIds);
        $charsMap = [];
        foreach ($charQuery->fetchAll() as $row) {
            $charsMap[(int)$row['build_id']] = [
                'name' => $row['name'],
                'icon' => $row['icon'],
            ];
        }

        $result = [];
        foreach ($builds as $build) {
            $arr = $build->toArray();
            $arr['perks'] = $perksMap[$build->getId()] ?? [];
            $arr['item'] = $itemsMap[$build->getId()] ?? null;
            $arr['addons'] = $addonsMap[$build->getId()] ?? [];
            $arr['character'] = $charsMap[$build->getId()] ?? null;
            $result[] = $arr;
        }
        return $result;
    }
}