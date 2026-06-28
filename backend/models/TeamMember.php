<?php

namespace Models;

use DateTime;

class TeamMember {
    public function __construct(
        private int $team_id,
        private int $user_id,
        private string $role,
        private DateTime $joined_at
    ){}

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
         * Get the value of role
         */ 
        public function getRole()
        {
                return $this->role;
        }

        /**
         * Set the value of role
         *
         * @return  self
         */ 
        public function setRole($role)
        {
                $this->role = $role;

                return $this;
        }

        /**
         * Get the value of joined_at
         */ 
        public function getJoined_at()
        {
                return $this->joined_at;
        }

        /**
         * Set the value of joined_at
         *
         * @return  self
         */ 
        public function setJoined_at($joined_at)
        {
                $this->joined_at = $joined_at;

                return $this;
        }
        }