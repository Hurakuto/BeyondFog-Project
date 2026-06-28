<?php

namespace Models;

use DateTime;

class Build {
    public function __construct(
        private int $user_id,
        private ?int $team_id,
        private string $title,
        private ?string $description,
        private ?string $visibility,
        private string $build_type,
        private ?int $character_id,
        private ?int $item_id,
        private ?int $offering_id,
        private DateTime $created_at,
        private DateTime $updated_at,
        private ?int $id
        ){}

        /**
         * Get the value of user_id
         */ 
        public function getUser_id()
        {
                return $this->user_id;
        }

        /**
         * Set the value of user_id
         *
         * @return  self
         */ 
        public function setUser_id($user_id)
        {
                $this->user_id = $user_id;

                return $this;
        }

        /**
         * Get the value of team_id
         */ 
        public function getTeam_id()
        {
                return $this->team_id;
        }

        /**
         * Set the value of team_id
         *
         * @return  self
         */ 
        public function setTeam_id($team_id)
        {
                $this->team_id = $team_id;

                return $this;
        }

        /**
         * Get the value of title
         */ 
        public function getTitle()
        {
                return $this->title;
        }

        /**
         * Set the value of title
         *
         * @return  self
         */ 
        public function setTitle($title)
        {
                $this->title = $title;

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
         * Get the value of visibility
         */ 
        public function getVisibility()
        {
                return $this->visibility;
        }

        /**
         * Set the value of visibility
         *
         * @return  self
         */ 
        public function setVisibility($visibility)
        {
                $this->visibility = $visibility;

                return $this;
        }

        /**
         * Get the value of build_type
         */ 
        public function getBuild_type()
        {
                return $this->build_type;
        }

        /**
         * Set the value of build_type
         *
         * @return  self
         */ 
        public function setBuild_type($build_type)
        {
                $this->build_type = $build_type;

                return $this;
        }

        /**
         * Get the value of character_id
         */ 
        public function getCharacter_id()
        {
                return $this->character_id;
        }

        /**
         * Set the value of character_id
         *
         * @return  self
         */ 
        public function setCharacter_id($character_id)
        {
                $this->character_id = $character_id;

                return $this;
        }

        /**
         * Get the value of item_id
         */ 
        public function getItem_id()
        {
                return $this->item_id;
        }

        /**
         * Set the value of item_id
         *
         * @return  self
         */ 
        public function setItem_id($item_id)
        {
                $this->item_id = $item_id;

                return $this;
        }

        /**
         * Get the value of offering_id
         */ 
        public function getOffering_id()
        {
                return $this->offering_id;
        }

        /**
         * Set the value of offering_id
         *
         * @return  self
         */ 
        public function setOffering_id($offering_id)
        {
                $this->offering_id = $offering_id;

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
         * Get the value of updated_at
         */ 
        public function getUpdated_at()
        {
                return $this->updated_at;
        }

        /**
         * Set the value of updated_at
         *
         * @return  self
         */ 
        public function setUpdated_at($updated_at)
        {
                $this->updated_at = $updated_at;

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

        /**
         * Convert build to array format
         *
         * @return array
         */
        public function toArray(): array
        {
                return [
                        'id' => $this->id,
                        'user_id' => $this->user_id,
                        'team_id' => $this->team_id,
                        'title' => $this->title,
                        'description' => $this->description,
                        'visibility' => $this->visibility,
                        'build_type' => $this->build_type,
                        'character_id' => $this->character_id,
                        'item_id' => $this->item_id,
                        'offering_id' => $this->offering_id,
                        'created_at' => $this->created_at->format('Y-m-d H:i:s'),
                        'updated_at' => $this->updated_at->format('Y-m-d H:i:s')
                ];
        }
}
