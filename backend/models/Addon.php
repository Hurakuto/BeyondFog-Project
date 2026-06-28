<?php

namespace Models;

class Addon {
    public function __construct(
        private string $name,
        private string $description,
        private string $role,
        private ?int $character_id,
        private ?int $item_type_id,
        private ?string $icon,
        private ?int $id = null
    ){}

    public function getIcon()
    {
            return $this->icon;
    }
     
    public function setIcon($icon)
    {
            $this->icon = $icon;
            return $this;
    }
    
    public function getName()
    {
            return $this->name;
    }
    
    public function setName($name)
    {
            $this->name = $name;
            return $this;
    }
    
    public function getDescription()
    {
            return $this->description;
    }
   
    public function setDescription($description)
    {
            $this->description = $description;
            return $this;
    }
    
    public function getRole()
    {
            return $this->role;
    }
     
    public function setRole($role)
    {
            $this->role = $role;
            return $this;
    }
    
    public function getCharacter_id()
    {
            return $this->character_id;
    }
    
    public function setCharacter_id($character_id)
    {
            $this->character_id = $character_id;
            return $this;
    }
    
    public function getItem_type_id()
    {
            return $this->item_type_id;
    }
    
    public function setItem_type_id($item_type_id)
    {
            $this->item_type_id = $item_type_id;
            return $this;
    }
    
    public function getId()
    {
            return $this->id;
    }

    public function setId($id)
    {
            $this->id = $id;
            return $this;
    }
}