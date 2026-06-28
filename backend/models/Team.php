<?php

namespace Models;

use DateTime;

class Team {
    public function __construct(
        private string $name,
        private ?string $description,
        private ?string $logo,
        private int $owner_id,
        private DateTime $created_at,
        private ?int $id
    ){}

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
         * Get the value of logo
         */ 
        public function getLogo()
        {
                return $this->logo;
        }

        /**
         * Set the value of logo
         *
         * @return  self
         */ 
        public function setLogo($logo)
        {
                $this->logo = $logo;

                return $this;
        }

        /**
         * Get the value of owner_id
         */ 
        public function getOwner_id()
        {
                return $this->owner_id;
        }

        /**
         * Set the value of owner_id
         *
         * @return  self
         */ 
        public function setOwner_id($owner_id)
        {
                $this->owner_id = $owner_id;

                return $this;
        }

        /**
         * Get the value of created_at
         */ 
        public function getCreated_at()
        {
                return $this->created_at;
        }

        /**
         * Set the value of created_at
         *
         * @return  self
         */ 
        public function setCreated_at($created_at)
        {
                $this->created_at = $created_at;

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

        private int $member_count = 0;

        public function getMember_count(): int {
                return $this->member_count;
        }

        public function setMember_count(int $count): self {
                $this->member_count = $count;
                return $this;
        }

        public function toArray(): array
        {
                return [
                        'id' => $this->id,
                        'name' => $this->name,
                        'description' => $this->description,
                        'logo' => $this->logo,
                        'owner_id' => $this->owner_id,
                        'created_at' => $this->created_at->format('Y-m-d H:i:s'),
                        'member_count' => $this->member_count
                ];
        }
}