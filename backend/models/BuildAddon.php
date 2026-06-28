<?php

namespace Models;

class BuildAddon {
    public function __construct(
        private int $build_id,
        private int $addon_id
    ){}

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
         * Get the value of addon_id
         */ 
        public function getAddon_id()
        {
                return $this->addon_id;
        }

        /**
         * Set the value of addon_id
         *
         * @return  self
         */ 
        public function setAddon_id($addon_id)
        {
                $this->addon_id = $addon_id;

                return $this;
        }
}