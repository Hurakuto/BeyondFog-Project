<?php
namespace Controllers;
use Middleware\AdminMiddleware;
use Managers\UserManager;
use Managers\PerkManager;
use Managers\ItemManager;
use Managers\AddonManager;
use Managers\OfferingManager;
use Models\Perk;
use Models\Item;
use Models\Addon;
use Models\Offering;
use Utils\DefaultData;

class AdminController extends AbstractController
{
    private $userManager;
    private $perkManager;
    private $itemManager;
    private $addonManager;
    private $offeringManager;

    public function __construct()
    {
        $this->userManager = new UserManager();
        $this->perkManager = new PerkManager();
        $this->itemManager = new ItemManager();
        $this->addonManager = new AddonManager();
        $this->offeringManager = new OfferingManager();
    }

    // ========== UTILISATEURS ==========
    public function listUsers()
    {
        AdminMiddleware::requireAdmin();
        $users = $this->userManager->findAll();
        $this->render('admin/users', ['users' => $users]);
    }

    // ========== PERKS ==========
    public function createPerk()
    {
        AdminMiddleware::requireAdmin();

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $this->json(['error' => 'Method not allowed.'], 405);
        }

        $data = $_POST;
        $file = $_FILES['icon'] ?? null;

        if (!isset($data['name']) || !isset($data['role'])) {
            return $this->json(['error' => 'Name and role are required.'], 400);
        }

        $iconPath = null;
        try {
            $uploadDir = ROOT_PATH . '/frontend/assets/perks/' . $data['role'] . '/';
            $filename = $this->handleImageUpload($file, $uploadDir, 'perk_');
            if ($filename) {
                $iconPath = '/frontend/assets/perks/' . $data['role'] . '/' . $filename;
            }
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }

        try {
            $perk = new Perk(
                $data['name'],
                $data['description'] ?? null,
                $data['role'],
                $iconPath
            );

            if ($this->perkManager->create($perk)) {
                return $this->json(['message' => 'Perk created successfully!', 'iconPath' => $iconPath], 201);
            }
            return $this->json(['error' => 'Error creating perk.'], 500);
        } catch (Exception $e) {
            if ($iconPath && file_exists(ROOT_PATH . $iconPath)) {
                unlink(ROOT_PATH . $iconPath);
            }
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    // ========== ITEMS ==========
    public function createItem() {
        AdminMiddleware::requireAdmin();

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $this->json(['error' => 'Method not allowed.'], 405);
        }

        $data = $_POST;
        $file = $_FILES['icon'] ?? null;

        if (!isset($data['name']) || !isset($data['role'])) {
            return $this->json(['error' => 'Name and role are required.'], 400);
        }

        $iconPath = null;
        try {
            $uploadDir = ROOT_PATH . '/frontend/assets/items/' . $data['role'] . '/';
            $filename = $this->handleImageUpload($file, $uploadDir, 'item_');
            if ($filename) {
                $iconPath = '/frontend/assets/items/' . $data['role'] . '/' . $filename;
            }
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }

        try {
            $item = new Item(
                $data['name'],
                $data['description'] ?? '',
                $iconPath,
                !empty($data['item_type_id']) ? (int)$data['item_type_id'] : null
            );
            if ($this->itemManager->create($item)) {
                return $this->json(['message' => 'Item created successfully!', 'iconPath' => $iconPath], 201);
            }
            return $this->json(['error' => 'Error creating item.'], 500);
        } catch (\Exception $e) {
            if ($iconPath && file_exists(ROOT_PATH . $iconPath)) {
                unlink(ROOT_PATH . $iconPath);
            }
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    // ========== ADDONS ==========
    public function createAddon()
    {
        AdminMiddleware::requireAdmin();

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $this->json(['error' => 'Method not allowed.'], 405);
        }

        $data = $_POST;
        $file = $_FILES['icon'] ?? null;

        if (!isset($data['name']) || !isset($data['role'])) {
            return $this->json(['error' => 'Name and role are required.'], 400);
        }

        $iconPath = null;
        try {
            $uploadDir = ROOT_PATH . '/frontend/assets/addons/' . $data['role'] . '/';
            $filename = $this->handleImageUpload($file, $uploadDir, 'addon_');
            if ($filename) {
                $iconPath = '/frontend/assets/addons/' . $data['role'] . '/' . $filename;
            }
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }

        try {
            $addon = new Addon(
                $data['name'],
                $data['description'] ?? null,
                $data['role'],
                !empty($data['character_id']) ? (int)$data['character_id'] : null,
                !empty($data['item_type_id']) ? (int)$data['item_type_id'] : null,
                $iconPath,
                null
            );

            if ($this->addonManager->create($addon)) {
                return $this->json(['message' => 'Addon created successfully!', 'iconPath' => $iconPath], 201);
            }
            return $this->json(['error' => 'Error creating addon.'], 500);
        } catch (\Exception $e) {
            if ($iconPath && file_exists(ROOT_PATH . $iconPath)) {
                unlink(ROOT_PATH . $iconPath);
            }
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    // ========== OFFERINGS ==========
    public function createOffering()
    {
        AdminMiddleware::requireAdmin();

        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            return $this->json(['error' => 'Method not allowed.'], 405);
        }

        $data = $_POST;
        $file = $_FILES['icon'] ?? null;

        if (!isset($data['name'])) {
            return $this->json(['error' => 'Name is required.'], 400);
        }

        $iconPath = null;
        try {
            $uploadDir = ROOT_PATH . '/frontend/assets/offerings/';
            $filename = $this->handleImageUpload($file, $uploadDir, 'offering_');
            if ($filename) {
                $iconPath = '/frontend/assets/offerings/' . $filename;
            }
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 400);
        }

        try {
            $offering = new Offering(
                $data['name'],
                $data['description'] ?? null,
                $data['rarity'] ?? 'common',
                $iconPath
            );

            if ($this->offeringManager->create($offering)) {
                return $this->json(['message' => 'Offering created successfully!', 'iconPath' => $iconPath], 201);
            }
            return $this->json(['error' => 'Error creating offering.'], 500);
        } catch (Exception $e) {
            if ($iconPath && file_exists(ROOT_PATH . $iconPath)) {
                unlink(ROOT_PATH . $iconPath);
            }
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }

    /**
     * Importe les données par défaut (perks, items, addons, characters, offerings)
     * + Gère l'upload des images avec noms uniques
     */
    public function importDefaultData() {
        AdminMiddleware::requireAdmin();

        $data = [
            'perks' => DefaultData::getDefaultPerks(),
            'addons' => DefaultData::getDefaultAddons(),
            'items' => DefaultData::getDefaultItems(),
            'characters' => DefaultData::getDefaultCharacters(),
            'offerings' => DefaultData::getDefaultOfferings(),
        ];

        $summary = $this->executeImportWithImages($data);

        return $this->json([
            'message' => 'Data imported successfully!',
            'summary' => $summary
        ], 200);
    }

    /**
     * Copie une image depuis default-images/ vers uploads/ avec un nom unique
     */
    private function copyImageToUploads(string $sourceRelativePath, string $entityType, string $role): ?string {
        $sourcePath = ROOT_PATH . '/frontend/assets/default-images/' . $sourceRelativePath;

        // Vérifie que le fichier source existe
        if (!file_exists($sourcePath)) {
            return null;
        }

        // Crée le répertoire de destination s'il n'existe pas
        $uploadDir = ROOT_PATH . '/frontend/assets/' . $entityType . '/' . $role . '/';
        if (!file_exists($uploadDir)) {
            mkdir($uploadDir, 0755, true);
        }

        // Génère un nom unique
        $ext = pathinfo($sourcePath, PATHINFO_EXTENSION);
        $filename = uniqid($entityType . '_', true) . '.' . $ext;
        $destination = $uploadDir . $filename;

        // Copie le fichier
        if (copy($sourcePath, $destination)) {
            // Retourne le chemin relatif pour la DB (ex: /uploads/perks/survivor/perk_abc123.png)
            return '/frontend/assets/' . $entityType . '/' . $role . '/' . $filename;
        }

        return null;
    }

    /**
     * Exécute l'import avec gestion des images
     */
    private function executeImportWithImages(array $data): string {
        $perkManager = new PerkManager();
        $addonManager = new AddonManager();
        $itemManager = new ItemManager();
        $offeringManager = new OfferingManager();
        $itemTypeManager = new \Managers\ItemTypeManager();
        $db = \Database::getInstance();

        $summaryLines = [];
        $counts = [
            'perks' => 0,
            'addons' => 0,
            'items' => 0,
            'characters' => 0,
            'offerings' => 0
        ];

        // Fonction pour vérifier si un élément existe déjà
        $exists = function($table, $name) use ($db) {
            $query = $db->prepare("SELECT COUNT(*) FROM {$table} WHERE name = :name");
            $query->execute(['name' => $name]);
            return $query->fetchColumn() > 0;
        };

        // --- ITEM TYPES ---
        $itemTypeNames = ['Flashlight', 'Firecracker', 'Fog Vial', 'Key', 'Map', 'Medical Kit', 'Toolbox'];
        $itemTypeIds = [];
        foreach ($itemTypeNames as $typeName) {
            $type = $itemTypeManager->findByName($typeName);
            if (!$type) {
                try {
                    $newType = new \Models\ItemType($typeName);
                    $type = $itemTypeManager->create($newType);
                } catch (\Exception $e) {
                    $summaryLines[] = "❌ ItemType '{$typeName}': " . $e->getMessage();
                }
            }
            if ($type) {
                $itemTypeIds[$typeName] = $type->getId();
            }
        }

        // --- CHARACTERS ---
        if (!empty($data['characters'])) {
            foreach ($data['characters'] as &$characterData) {
                if ($exists('characters', $characterData['name'])) {
                    $summaryLines[] = "⚠️  Character '{$characterData['name']}' existe déjà (ignoré).";
                    continue;
                }
                try {
                    // Gère l'image si elle existe
                    if (!empty($characterData['icon'])) {
                        $iconPath = $this->copyImageToUploads(
                            'characters/' . $characterData['role'] . '/' . $characterData['icon'],
                            'characters',
                            $characterData['role']
                        );
                        $characterData['icon'] = $iconPath;
                    }

                    $query = $db->prepare('
                        INSERT INTO characters (name, role, icon)
                        VALUES (:name, :role, :icon)
                    ');
                    $success = $query->execute([
                        'name' => $characterData['name'],
                        'role' => $characterData['role'],
                        'icon' => $characterData['icon'] ?? null
                    ]);
                    if ($success) {
                        $counts['characters']++;
                    }
                } catch (Exception $e) {
                    $summaryLines[] = "❌ Character '{$characterData['name']}': " . $e->getMessage();
                }
            }
            $summaryLines[] = "✅ Characters: {$counts['characters']} inséré(s)";
        }

        // --- PERKS (avec images) ---
        if (!empty($data['perks'])) {
            foreach ($data['perks'] as &$perkData) {
                if ($exists('perks', $perkData['name'])) {
                    $summaryLines[] = "⚠️  Perk '{$perkData['name']}' existe déjà (ignoré).";
                    continue;
                }
                try {
                    // Gère l'image si elle existe
                    if (!empty($perkData['icon'])) {
                        $iconPath = $this->copyImageToUploads(
                            'perks/' . $perkData['role'] . '/' . $perkData['icon'],
                            'perks',
                            $perkData['role']
                        );
                        $perkData['icon'] = $iconPath; // Remplace par le chemin final
                    }

                    $perk = new Perk(
                        $perkData['name'],
                        $perkData['description'] ?? null,
                        $perkData['role'],
                        $perkData['icon'] ?? null,
                        null,
                        $perkData['tags'] ?? []
                    );
                    $created = $perkManager->create($perk);
                    if ($created) {
                        $counts['perks']++;
                    }
                } catch (Exception $e) {
                    $summaryLines[] = "❌ Perk '{$perkData['name']}': " . $e->getMessage();
                }
            }
            $summaryLines[] = "✅ Perks: {$counts['perks']} inséré(s)";
        }

        // --- ADDONS (avec images) ---
        if (!empty($data['addons'])) {
            foreach ($data['addons'] as &$addonData) {

                // Vérification d'existence adaptée : name + character pour les killers, name seul pour les survivors
                if ($addonData['role'] === 'killer' && !empty($addonData['character_name'])) {
                    $q = $db->prepare("
                        SELECT COUNT(*) FROM addons a
                        JOIN characters c ON a.character_id = c.id
                        WHERE a.name = :name AND c.name = :character_name
                    ");
                    $q->execute([
                        'name'           => $addonData['name'],
                        'character_name' => $addonData['character_name'],
                    ]);
                    $alreadyExists = $q->fetchColumn() > 0;
                } else {
                    $alreadyExists = $exists('addons', $addonData['name']);
                }

                if ($alreadyExists) {
                    $label = $addonData['character_name'] ?? $addonData['role'];
                    $summaryLines[] = "⚠️  Addon '{$addonData['name']}' ({$label}) existe déjà (ignoré).";
                    continue;
                }

                try {
                    $addonItemTypeId = null;
                    if ($addonData['role'] === 'survivor' && !empty($addonData['icon'])) {
                        $itemTypeName = null;
                        if (str_contains($addonData['icon'], 'flashlight')) {
                            $itemTypeName = 'Flashlight';
                        } elseif (str_contains($addonData['icon'], 'fog_vial')) {
                            $itemTypeName = 'Fog Vial';
                        } elseif (str_contains($addonData['icon'], 'key')) {
                            $itemTypeName = 'Key';
                        } elseif (str_contains($addonData['icon'], 'map')) {
                            $itemTypeName = 'Map';
                        } elseif (str_contains($addonData['icon'], 'medkit')) {
                            $itemTypeName = 'Medical Kit';
                        } elseif (str_contains($addonData['icon'], 'toolbox')) {
                            $itemTypeName = 'Toolbox';
                        }
                        $addonItemTypeId = $itemTypeName && isset($itemTypeIds[$itemTypeName]) ? $itemTypeIds[$itemTypeName] : null;
                    }

                    if (!empty($addonData['icon'])) {
                        $iconPath = $this->copyImageToUploads(
                            'addons/' . $addonData['icon'],
                            'addons',
                            $addonData['role']
                        );
                        $addonData['icon'] = $iconPath;
                    }

                    $addonCharacterId = null;
                    if ($addonData['role'] === 'killer' && !empty($addonData['character_name'])) {
                        $q = $db->prepare("SELECT id FROM characters WHERE name = :name");
                        $q->execute(['name' => $addonData['character_name']]);
                        $charId = $q->fetchColumn();
                        if ($charId) {
                            $addonCharacterId = (int)$charId;
                        }
                    }

                    $addon = new Addon(
                        $addonData['name'],
                        $addonData['description'] ?? null,
                        $addonData['role'],
                        $addonCharacterId,
                        $addonItemTypeId,
                        $addonData['icon'] ?? null
                    );

                    if ($addonManager->create($addon)) {
                        $counts['addons']++;
                    }
                } catch (Exception $e) {
                    $summaryLines[] = "❌ Addon '{$addonData['name']}': " . $e->getMessage();
                }
            }
            $summaryLines[] = "✅ Addons: {$counts['addons']} inséré(s)";
        }

        // --- ITEMS (avec images) ---
        if (!empty($data['items'])) {
            foreach ($data['items'] as &$itemData) {
                if ($exists('items', $itemData['name'])) {
                    $summaryLines[] = "⚠️  Item '{$itemData['name']}' existe déjà (ignoré).";
                    continue;
                }
                try {
                    $itemTypeName = null;
                    if (!empty($itemData['icon'])) {
                        if (str_contains($itemData['icon'], 'flashlight')) {
                            $itemTypeName = 'Flashlight';
                        } elseif (str_contains($itemData['icon'], 'firecracker')) {
                            $itemTypeName = 'Firecracker';
                        } elseif (str_contains($itemData['icon'], 'fog_vial')) {
                            $itemTypeName = 'Fog Vial';
                        } elseif (str_contains($itemData['icon'], 'key')) {
                            $itemTypeName = 'Key';
                        } elseif (str_contains($itemData['icon'], 'map')) {
                            $itemTypeName = 'Map';
                        } elseif (str_contains($itemData['icon'], 'medkit')) {
                            $itemTypeName = 'Medical Kit';
                        } elseif (str_contains($itemData['icon'], 'toolbox')) {
                            $itemTypeName = 'Toolbox';
                        }
                    }
                    $itemTypeId = $itemTypeName && isset($itemTypeIds[$itemTypeName]) ? $itemTypeIds[$itemTypeName] : null;

                    // Gère l'image si elle existe
                    if (!empty($itemData['icon'])) {
                        $iconPath = $this->copyImageToUploads(
                            'items/' . $itemData['icon'],
                            'items',
                            'survivor'
                        );
                        $itemData['icon'] = $iconPath;
                    }

                    $item = new Item(
                        $itemData['name'],
                        $itemData['description'] ?? null,
                        $itemData['icon'] ?? null,
                        $itemTypeId
                    );
                    if ($itemManager->create($item)) {
                        $counts['items']++;
                    }
                } catch (Exception $e) {
                    $summaryLines[] = "❌ Item '{$itemData['name']}': " . $e->getMessage();
                }
            }
            $summaryLines[] = "✅ Items: {$counts['items']} inséré(s)";
        }

        // --- OFFERINGS ---
        if (!empty($data['offerings'])) {
            foreach ($data['offerings'] as $offeringData) {
                if ($exists('offerings', $offeringData['name'])) {
                    $summaryLines[] = "⚠️  Offering '{$offeringData['name']}' existe déjà (ignoré).";
                    continue;
                }
                try {
                    if (!empty($offeringData['icon'])) {
                        $iconPath = $this->copyImageToUploads(
                            'offerings/' . $offeringData['role'] . '/' . $offeringData['icon'], 
                            'offerings',
                            $offeringData['role']
                        );
                        $offeringData['icon'] = $iconPath;
                    }

                    $offering = new Offering(
                        $offeringData['name'],
                        $offeringData['description'] ?? null,
                        $offeringData['role'] ?? 'both',
                        $offeringData['icon'] ?? null
                    );
                    if ($offeringManager->create($offering)) {
                        $counts['offerings']++;
                    }
                } catch (Exception $e) {
                    $summaryLines[] = "❌ Offering '{$offeringData['name']}': " . $e->getMessage();
                }
            }
            $summaryLines[] = "✅ Offerings: {$counts['offerings']} inséré(s)";
        }

        return implode("\n", $summaryLines);
    }

    /**
     * Gère l'upload et la compression d'une image en WebP
     */
    private function handleImageUpload(?array $file, string $uploadDir, string $prefix): ?string
    {
        if (!$file || $file['error'] !== UPLOAD_ERR_OK) {
            return null;
        }

        $allowedTypes = ['image/png', 'image/jpeg', 'image/gif', 'image/webp'];
        $fileInfo = finfo_open(FILEINFO_MIME_TYPE);
        $mime = finfo_file($fileInfo, $file['tmp_name']);
        finfo_close($fileInfo);

        if (!in_array($mime, $allowedTypes)) {
            throw new Exception('Type de fichier non autorisé (PNG, JPEG, GIF, WebP uniquement).');
        }

        if ($file['size'] > 5 * 1024 * 1024) {
            throw new Exception('Fichier trop volumineux (max 5Mo).');
        }

        if (!file_exists($uploadDir)) {
            mkdir($uploadDir, 0755, true);
        }

        // Toujours sauvegarder en .webp pour la compression si GD est activé
        $useCompression = function_exists('imagecreatefrompng');
        
        $ext = pathinfo($file['name'], PATHINFO_EXTENSION);
        $filename = uniqid($prefix, true) . ($useCompression ? '.webp' : '.' . $ext);
        $destination = $uploadDir . $filename;

        if (!$useCompression) {
            // GD non activé, on se contente de déplacer le fichier sans compression
            if (!move_uploaded_file($file['tmp_name'], $destination)) {
                throw new Exception('Échec de l\'upload de l\'icône.');
            }
            return $filename;
        }

        $image = null;
        switch ($mime) {
            case 'image/jpeg':
                $image = @imagecreatefromjpeg($file['tmp_name']);
                break;
            case 'image/png':
                $image = @imagecreatefrompng($file['tmp_name']);
                if ($image) {
                    imagepalettetotruecolor($image);
                    imagealphablending($image, true);
                    imagesavealpha($image, true);
                }
                break;
            case 'image/gif':
                $image = @imagecreatefromgif($file['tmp_name']);
                if ($image) {
                    imagepalettetotruecolor($image);
                    imagealphablending($image, true);
                    imagesavealpha($image, true);
                }
                break;
            case 'image/webp':
                $image = @imagecreatefromwebp($file['tmp_name']);
                break;
        }

        if ($image !== false && $image !== null) {
            // Compress to webp with quality 80
            imagewebp($image, $destination, 80);
            imagedestroy($image);
        } else {
            // Fallback si GD n'arrive pas à lire ou si l'extension n'est pas supportée
            if (!move_uploaded_file($file['tmp_name'], $destination)) {
                throw new Exception('Échec de l\'upload de l\'icône.');
            }
        }

        return $filename;
    }
}