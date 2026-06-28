<?php
namespace Services;

use Managers\BuildManager;
use Managers\BuildAddonManager;
use Managers\BuildPerkManager;
use Models\Build;
use Models\BuildAddon;
use Models\BuildPerk;

class BuildService
{
    private BuildManager $buildManager;
    private BuildAddonManager $buildAddonManager;
    private BuildPerkManager $buildPerkManager;
    private \Managers\BuildTagManager $buildTagManager;

    public function __construct()
    {
        $this->buildManager = new BuildManager();
        $this->buildAddonManager = new BuildAddonManager();
        $this->buildPerkManager = new BuildPerkManager();
        $this->buildTagManager = new \Managers\BuildTagManager();
    }

    public function create(Build $build, array $addonIds = [], array $perkIds = [], array $tagIds = []): bool
    {
        // Create the build record
        $created = $this->buildManager->create($build);
        if (!$created) {
            return false;
        }
        
        $buildId = $this->buildManager->getLastInsertId();
        $build = $this->buildManager->findById($buildId);
        
        if (!$build) {
            return false;
        }
        
        // Associate addons
        foreach ($addonIds as $addonId) {
            $this->buildAddonManager->create(new BuildAddon($build->getId(), $addonId));
        }
        
        // Associate perks
        foreach ($perkIds as $perkId) {
            $this->buildPerkManager->create(new BuildPerk($build->getId(), $perkId));
        }

        // Associate tags
        foreach ($tagIds as $tagId) {
            $this->buildTagManager->addTagToBuild($build->getId(), $tagId);
        }
        
        // Log team activity if associated with a team
        if ($build->getTeam_id()) {
            $userManager = new \Managers\UserManager();
            $user = $userManager->findById($build->getUser_id());
            $username = $user ? $user->getUsername() : 'Un membre';
            $activityManager = new \Managers\TeamActivityManager();
            $activityManager->log(
                $build->getTeam_id(),
                $build->getUser_id(),
                'build_create',
                "Le build '{$build->getTitle()}' a été partagé avec l'équipe par {$username}."
            );
        }
        
        return true;
    }

    public function getById(int $id): ?Build
    {
        return $this->buildManager->findById($id);
    }

    public function getUserBuilds(int $userId, int $limit = 10, int $offset = 0): array
    {
        $all = $this->buildManager->findByUserId($userId);
        if (!$all) return [];
        return array_slice($all, $offset, $limit);
    }

    public function getPublicBuilds(int $limit = 10, int $offset = 0): array
    {
        $all = $this->buildManager->findPublic();
        if (!$all) return [];
        return array_slice($all, $offset, $limit);
    }
}
?>
