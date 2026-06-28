<?php
namespace Controllers;

use Managers\CharacterManager;

class CharacterController extends AbstractController
{
    public function index()
    {
        $manager = new CharacterManager();
        $characters = $manager->findAll();
        $data = array_map(fn($c) => [
            'id'   => $c->getId(),
            'name' => $c->getName(),
            'role' => $c->getRole(),
            'icon' => $c->getIcon(),
        ], $characters);
        return $this->json(['characters' => $data]);
    }
}
