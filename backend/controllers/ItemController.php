<?php
namespace Controllers;

use Managers\ItemManager;

class ItemController extends AbstractController
{
    public function index()
    {
        $manager = new ItemManager();
        $items = $manager->findAll();
        $data = array_map(fn($i) => [
            'id'            => $i->getId(),
            'name'          => $i->getName(),
            'description'   => $i->getDescription(),
            'item_type_id'  => $i->getItem_type_id(),
            'icon'          => $i->getIcon(),
        ], $items);
        return $this->json(['items' => $data]);
    }
}
