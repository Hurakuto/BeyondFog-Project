<?php

namespace Utils;

/**
 * Classe pour gérer les réponses API
 */
class Response {
    
    public static function success($data = null, $message = 'Succès', $code = 200) {
        http_response_code($code);
        return json_encode([
            'success' => true,
            'message' => $message,
            'data' => $data
        ]);
    }

    public static function error($message = 'Erreur', $code = 400, $errors = null) {
        http_response_code($code);
        return json_encode([
            'success' => false,
            'message' => $message,
            'errors' => $errors
        ]);
    }
}

/**
 * Classe pour valider les données
 */
class Validator {
    
    public static function required($value, $name) {
        if (empty($value)) {
            throw new \Exception("$name est requis");
        }
        return true;
    }

    public static function email($value) {
        if (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
            throw new \Exception("Email invalide");
        }
        return true;
    }

    public static function minLength($value, $min, $name) {
        if (strlen($value) < $min) {
            throw new \Exception("$name doit faire au moins $min caractères");
        }
        return true;
    }

    public static function maxLength($value, $max, $name) {
        if (strlen($value) > $max) {
            throw new \Exception("$name ne doit pas dépasser $max caractères");
        }
        return true;
    }

    public static function unique($value, $manager, $field) {
        // À implémenter avec les managers
        return true;
    }
}

/**
 * Classe pour les exceptions personnalisées
 */
class ValidationException extends \Exception {
    public $errors = [];

    public function __construct($message = '', $errors = []) {
        parent::__construct($message);
        $this->errors = $errors;
    }
}
