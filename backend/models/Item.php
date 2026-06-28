<?php

namespace Models;

class Item{
    public function __construct(
        private string $name,
        private string $description,
        private ?string $icon,
        private ?int $item_type_id = null,
        private ?int $id = null
    ){}

    /**
     * Get the value of item_type_id
     */
    public function getItem_type_id()
    {
        return $this->item_type_id;
    }

    /**
     * Set the value of item_type_id
     *
     * @return  self
     */
    public function setItem_type_id($item_type_id)
    {
        $this->item_type_id = $item_type_id;

        return $this;
    }

        /**
         * Get the value of name
         */ 
        public function getName()
        {
                return $this->name;
        }

        /**
         * Set the value of name
         *
         * @return  self
         */ 
        public function setName($name)
        {
                $this->name = $name;

                return $this;
        }

        /**
         * Get the value of description
         */ 
        public function getDescription()
        {
                return $this->description;
        }

        /**
         * Set the value of description
         *
         * @return  self
         */ 
        public function setDescription($description)
        {
                $this->description = $description;

                return $this;
        }

        /**
         * Get the value of icon
         */ 
        public function getIcon()
        {
                return $this->icon;
        }

        /**
         * Set the value of icon
         *
         * @return  self
         */ 
        public function setIcon($icon)
        {
                $this->icon = $icon;

                return $this;
        }

        /**
         * Get the value of id
         */ 
        public function getId()
        {
                return $this->id;
        }

        /**
         * Set the value of id
         *
         * @return  self
         */ 
        public function setId($id)
        {
                $this->id = $id;

                return $this;
        }
}