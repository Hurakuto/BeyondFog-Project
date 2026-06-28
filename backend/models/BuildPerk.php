<?php

namespace Models;

class BuildPerk {
    public function __construct(
        private int $build_id,
        private int $perk_id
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
         * Get the value of perk_id
         */ 
        public function getPerk_id()
        {
                return $this->perk_id;
        }

        /**
         * Set the value of perk_id
         *
         * @return  self
         */ 
        public function setPerk_id($perk_id)
        {
                $this->perk_id = $perk_id;

                return $this;
        }
}