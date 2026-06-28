<?php
namespace Utils;

class UrlHelper
{
    /**
     * Supprime le slash final d'une URL si présent.
     * @param string $url L'URL à nettoyer
     * @return string L'URL sans slash final
     */
    public static function removeTrailingSlash(string $url): string
    {
        return rtrim($url, '/');
    }
}