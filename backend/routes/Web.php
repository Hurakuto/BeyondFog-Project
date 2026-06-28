<?php

namespace Routes;

use Router;

class Web
{
    public static function register(Router $router)
    {
        $router->get('/', 'ViewController@home');
        $router->get('/login', 'ViewController@login');
        $router->get('/register', 'ViewController@register');
        $router->get('/verify', 'ViewController@verify');
        $router->get('/settings', 'ViewController@settings');
        $router->get('/profile', 'ViewController@profile');
        $router->get('/profile/{id}', 'ViewController@publicProfile');
        $router->get('/my-builds', 'ViewController@myBuilds');
        $router->get('/teams', 'ViewController@teams');
        $router->get('/my-teams', 'ViewController@myTeams');
        $router->get('/team/{id}', 'ViewController@teamDetail');
        $router->get('/builds', 'ViewController@builds');
        $router->get('/build/{id}', 'ViewController@buildDetail');
        $router->get('/create-build', 'ViewController@createBuild');
        $router->get('/notifications', 'ViewController@notifications');
        $router->get('/edit-build/{id}', 'ViewController@editBuild');
        $router->get('/admin', 'ViewController@adminDashboard');
        $router->get('/admin/users', 'ViewController@listUsers');
        $router->get('/admin/perks/create-perk', 'ViewController@createPerk');
        $router->get('/admin/items/create-item', 'ViewController@createItem');
        $router->get('/admin/addons/create-addon', 'ViewController@createAddon');
        $router->get('/admin/offerings/create-offering', 'ViewController@createOffering');
        $router->get('/admin/offerings', 'ViewController@listOfferings');
        $router->get('/admin/perks', 'ViewController@listPerks');
        $router->get('/admin/addons', 'ViewController@listAddons');
        $router->get('/admin/items', 'ViewController@listItems');
        $router->get('/admin/characters', 'ViewController@listCharacters');
        $router->get('/admin/teams', 'ViewController@listTeams');
        $router->get('/random-generator', 'ViewController@randomGenerator');
    }
}
