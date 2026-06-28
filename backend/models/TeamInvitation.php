<?php

namespace Models;

use DateTime;

class TeamInvitation {
    public function __construct(
        private int $team_id,
        private int $sender_id,
        private ?int $receiver_id,
        private ?string $email,
        private ?string $token,
        private ?string $verification_code,
        private string $status,
        private DateTime $created_at,
        private ?DateTime $expires_at,
        private ?int $id = null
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
         * Get the value of sender_id
         */ 
        public function getSender_id()
        {
                return $this->sender_id;
        }

        /**
         * Set the value of sender_id
         *
         * @return  self
         */ 
        public function setSender_id($sender_id)
        {
                $this->sender_id = $sender_id;

                return $this;
        }

        /**
         * Get the value of receiver_id
         */ 
        public function getReceiver_id()
        {
                return $this->receiver_id;
        }

        /**
         * Set the value of receiver_id
         *
         * @return  self
         */ 
        public function setReceiver_id($receiver_id)
        {
                $this->receiver_id = $receiver_id;

                return $this;
        }

        /**
         * Get the value of email
         */ 
        public function getEmail()
        {
                return $this->email;
        }

        /**
         * Set the value of email
         *
         * @return  self
         */ 
        public function setEmail($email)
        {
                $this->email = $email;

                return $this;
        }

        /**
         * Get the value of token
         */ 
        public function getToken()
        {
                return $this->token;
        }

        /**
         * Set the value of token
         *
         * @return  self
         */ 
        public function setToken($token)
        {
                $this->token = $token;

                return $this;
        }

        /**
         * Get the value of verification_code
         */ 
        public function getVerification_code()
        {
                return $this->verification_code;
        }

        /**
         * Set the value of verification_code
         *
         * @return  self
         */ 
        public function setVerification_code($verification_code)
        {
                $this->verification_code = $verification_code;

                return $this;
        }

        /**
         * Get the value of status
         */ 
        public function getStatus()
        {
                return $this->status;
        }

        /**
         * Set the value of status
         *
         * @return  self
         */ 
        public function setStatus($status)
        {
                $this->status = $status;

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
         * Get the value of expires_at
         */ 
        public function getExpires_at()
        {
                return $this->expires_at;
        }

        /**
         * Set the value of expires_at
         *
         * @return  self
         */ 
        public function setExpires_at($expires_at)
        {
                $this->expires_at = $expires_at;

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