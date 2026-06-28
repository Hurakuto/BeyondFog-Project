<?php
namespace Controllers;

use Managers\AddonManager;

class AddonController extends AbstractController
{
    public function index()
    {
        $manager = new AddonManager();
        $addons = $manager->findAll();
        $data = array_map(fn($a) => [
            'id'            => $a->getId(),
            'name'          => $a->getName(),
            'description'   => $a->getDescription(),
            'role'          => $a->getRole(),
            'character_id'  => $a->getCharacter_id(),
            'item_type_id'  => $a->getItem_type_id(),
            'icon'          => $a->getIcon(),
        ], $addons);
        return $this->json(['addons' => $data]);
    }
}
