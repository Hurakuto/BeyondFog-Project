<?php

namespace Managers;

use Database;
use PDO;

abstract class AbstractManager
{
    protected $db;

    public function __construct()
    {
        // On récupère l'instance PDO via la classe Database
        $this->db = Database::getInstance();
    }

    public function getDb()
    {
        return $this->db;
    }
}
