<?php

namespace Models;

use DateTime;

class Comment {
    public function __construct(
        private int $user_id,
        private int $build_id,
        private string $content,
        private DateTime $created_at,
        private ?int $id = null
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
         * Get the value of build_id
         */ 
        public function getBuild_id()
        {
                return $this->build_id;
        }

        /**
         * Set the value of build_id
         *
         * @return  self
         */ 
        public function setBuild_id($build_id)
        {
                $this->build_id = $build_id;

                return $this;
        }

        /**
         * Get the value of content
         */ 
        public function getContent()
        {
                return $this->content;
        }

        /**
         * Set the value of content
         *
         * @return  self
         */ 
        public function setContent($content)
        {
                $this->content = $content;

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

        /**
         * Convert comment to array format
         *
         * @return array
         */
        public function toArray(): array
        {
                return [
                        'id' => $this->id,
                        'user_id' => $this->user_id,
                        'build_id' => $this->build_id,
                        'content' => $this->content,
                        'created_at' => $this->created_at->format('Y-m-d H:i:s')
                ];
        }
}