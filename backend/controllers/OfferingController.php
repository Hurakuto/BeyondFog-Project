<?php
namespace Controllers;

use Managers\OfferingManager;

class OfferingController extends AbstractController
{
    public function index()
    {
        $manager = new OfferingManager();
        $offerings = $manager->findAll();
        $data = array_map(fn($o) => [
            'id'          => $o->getId(),
            'name'        => $o->getName(),
            'description' => $o->getDescription(),
            'role'        => $o->getRole(),
            'icon'        => $o->getIcon(),
        ], $offerings);
        return $this->json(['offerings' => $data]);
    }
}
