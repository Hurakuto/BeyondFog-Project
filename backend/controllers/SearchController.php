<?php

namespace Controllers;

use Database;

class SearchController extends AbstractController
{
    public function search()
    {
        $query = $_GET['q'] ?? '';
        
        if (empty(trim($query))) {
            return $this->json([], 200);
        }

        $searchTerm = '%' . trim($query) . '%';
        $type = $_GET['type'] ?? null;
        
        $db = Database::getInstance();
        $results = [
            'users'  => [],
            'teams'  => [],
            'perks'  => [],
            'builds' => []
        ];

        try {
            // Search users
            $stmt = $db->prepare('SELECT id, username, avatar FROM users WHERE username LIKE :q LIMIT 5');
            $stmt->execute(['q' => $searchTerm]);
            $results['users'] = $stmt->fetchAll();

            // Search teams
            $stmt = $db->prepare('SELECT id, name, logo FROM teams WHERE name LIKE :q LIMIT 5');
            $stmt->execute(['q' => $searchTerm]);
            $results['teams'] = $stmt->fetchAll();

            // Search perks
            $stmt = $db->prepare('SELECT id, name, icon, category FROM perks WHERE name LIKE :q LIMIT 5');
            $stmt->execute(['q' => $searchTerm]);
            $results['perks'] = $stmt->fetchAll();

            // Search builds — use two distinct param names to avoid PDO duplicate placeholder issue
            $buildSql = '
                SELECT b.id, b.title, b.build_type, b.created_at, u.username as creator,
                (SELECT COUNT(*) FROM favorites f WHERE f.build_id = b.id) as favorite_count
                FROM builds b
                LEFT JOIN users u ON b.user_id = u.id
                WHERE (b.title LIKE :qtitle OR b.description LIKE :qdesc) AND b.visibility = "public"
            ';
            
            $params = [
                'qtitle' => $searchTerm,
                'qdesc'  => $searchTerm,
            ];
            
            if ($type && in_array($type, ['survivor', 'killer'])) {
                $buildSql .= ' AND b.build_type = :type';
                $params['type'] = $type;
            }
            
            $buildSql .= ' ORDER BY favorite_count DESC, b.created_at DESC LIMIT 5';
            
            $stmt = $db->prepare($buildSql);
            $stmt->execute($params);
            $results['builds'] = $stmt->fetchAll();

            return $this->json($results, 200);
        } catch (\Exception $e) {
            return $this->json(['error' => 'Search error: ' . $e->getMessage()], 500);
        }
    }
}
