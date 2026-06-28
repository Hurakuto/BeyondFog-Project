<?php
namespace Controllers;

use Managers\PerkManager;

class PerkController extends AbstractController
{
    public function index()
    {
        $manager = new PerkManager();
        $perks = $manager->findAll();
        $data = array_map(fn($p) => [
            'id'          => $p->getId(),
            'name'        => $p->getName(),
            'description' => $p->getDescription(),
            'role'        => $p->getCategory(),
            'icon'        => $p->getIcon(),
        ], $perks);
        return $this->json(['perks' => $data]);
    }
}
