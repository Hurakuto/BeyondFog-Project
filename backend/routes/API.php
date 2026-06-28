<?php

namespace Routes;

use Router;

class API
{
    public static function register(Router $router)
    {
        // ===== AUTHENTICATION =====
        $router->post('/api/auth/register', 'UserController@register');
        $router->post('/api/auth/login', 'UserController@login');
        $router->post('/api/auth/logout', 'UserController@logout');
        $router->post('/api/auth/verify', 'UserController@verifyCode');

        // ===== USER PROFILE =====
        $router->get('/api/user/profile', 'UserController@getProfile');
        $router->get('/api/user/profile/{id}', 'UserController@getPublicProfile');
        $router->put('/api/user/profile', 'UserController@updateProfile');
        $router->delete('/api/user/account', 'UserController@deleteAccount');
        $router->get('/api/user/dashboard-stats', 'UserController@getDashboardStats');
        $router->get('/api/user/favorites', 'UserController@getUserFavorites');

        // ===== TEAMS =====
        $router->post('/api/team/create', 'TeamController@create');
        $router->post('/api/team/invite', 'TeamController@invite');
        $router->get('/api/user/invitations', 'TeamController@getMyInvitations');
        $router->post('/api/invitation/request-accept', 'TeamController@requestAccept');
        $router->post('/api/invitation/accept', 'TeamController@acceptInvitation');
        $router->post('/api/invitation/decline', 'TeamController@declineInvitation');
        $router->get('/api/teams', 'TeamController@getPublicTeams');
        $router->get('/api/team/{id}', 'TeamController@getTeam');
        $router->get('/api/user/teams', 'TeamController@getUserTeams');
        $router->get('/api/admin/teams', 'TeamController@getAllTeams');
        $router->delete('/api/admin/team/{id}', 'TeamController@deleteTeam');
        $router->delete('/api/team/{id}', 'TeamController@deleteTeamAsCaptain');
        $router->put('/api/team/{id}', 'TeamController@update');
        $router->delete('/api/team/{teamId}/member/{userId}', 'TeamController@removeMember');
        $router->delete('/api/team/{teamId}/leave', 'TeamController@leaveTeam');
        $router->get('/api/team/{id}/builds', 'TeamController@getTeamBuilds');
        $router->get('/api/team/{id}/activities', 'TeamController@getActivities');

        // ===== GAME DATA (public) =====
        $router->get('/api/characters', 'CharacterController@index');
        $router->get('/api/perks', 'PerkController@index');
        $router->get('/api/items', 'ItemController@index');
        $router->get('/api/addons', 'AddonController@index');
        $router->get('/api/offerings', 'OfferingController@index');

        // ===== BUILDS =====
        $router->post('/api/build/create', 'BuildController@create');
        $router->get('/api/build/random', 'BuildController@generateRandomBuild');
        $router->get('/api/build/{id}', 'BuildController@getBuild');
        $router->get('/api/builds/my-builds', 'BuildController@getUserBuilds');
        $router->get('/api/builds/public', 'BuildController@getPublicBuilds');
        $router->post('/api/build/analyze-synergy', 'BuildController@analyzeSynergy');
        $router->put('/api/build/{id}', 'BuildController@update');
        $router->delete('/api/build/{id}', 'BuildController@delete');

        // Comments
        $router->post('/api/build/{id}/comments', 'CommentController@create');
        $router->put('/api/comments/{id}', 'CommentController@update');
        $router->delete('/api/comments/{id}', 'CommentController@delete');

        // Notifications
        $router->get('/api/notifications', 'NotificationController@getNotifications');
        $router->get('/api/notifications/unread-count', 'NotificationController@getUnreadCount');
        $router->put('/api/notifications/{id}/read', 'NotificationController@markRead');
        $router->put('/api/notifications/read-all', 'NotificationController@markAllRead');

        // ===== TAGS =====
        $router->get('/api/tags', 'TagController@getAll');
        $router->post('/api/tags', 'TagController@create');

        // ===== SEARCH =====
        $router->get('/api/search', 'SearchController@search');

        // ===== FAVORITES =====
        $router->get('/api/favorites/{build_id}', 'FavoriteController@checkStatus');
        $router->post('/api/favorites/{build_id}', 'FavoriteController@toggle');

        // ===== COMMENTS =====
        $router->get('/api/comments/build/{build_id}', 'CommentController@getForBuild');
        $router->post('/api/comments', 'CommentController@create');

        // ===== ADMIN =====
        // PERKS
        $router->post('/api/admin/perks/create', 'AdminController@createPerk');

        // ITEMS
        $router->post('/api/admin/items/create', 'AdminController@createItem');

        // ADDONS
        $router->post('/api/admin/addons/create', 'AdminController@createAddon');

        // OFFERINGS
        $router->post('/api/admin/offerings/create', 'AdminController@createOffering');
    
        $router->post('/api/admin/import-default-data', 'AdminController@importDefaultData');    
    
    }
}
