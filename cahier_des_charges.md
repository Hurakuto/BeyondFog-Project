# Cahier des charges — BeyondFog

## Présentation du projet

### Nom du projet

BeyondFog

### Type de projet

Application web communautaire autour du jeu Dead by Daylight.

### Contexte

Dead by Daylight est un jeu multijoueur compétitif dans lequel les joueurs utilisent des combinaisons de perks, d’items et d’add-ons afin de créer des stratégies adaptées à leur style de jeu.

Actuellement, il existe peu de plateformes permettant :

* la création avancée de builds,
* la collaboration en équipe,
* la gestion privée de stratégies compétitives,
* l’organisation de builds selon des rôles et permissions.

Le projet BeyondFog a pour objectif de répondre à ce besoin en proposant une plateforme web moderne permettant aux joueurs de créer, partager et organiser leurs builds individuellement ou en équipe.

---

# Objectifs du projet

## Objectifs principaux

L’application devra permettre :

* La création de builds Survivor et Killer.
* La sauvegarde et la gestion de builds personnalisés.
* La création d’équipes compétitives.
* La gestion des rôles utilisateurs dans une équipe.
* Le partage privé ou public des builds.
* La gestion d’invitations pour rejoindre une équipe.
* L’accès à un dashboard personnalisé.
* Une interface responsive moderne.

---

# Public ciblé

L’application s’adresse principalement :

* aux joueurs de Dead by Daylight,
* aux équipes compétitives,
* aux créateurs de contenu,
* aux joueurs souhaitant organiser leurs stratégies.

---

# Technologies utilisées

## Backend

### PHP

Le backend sera développé en PHP afin de gérer :

* l’authentification,
* les requêtes API,
* les permissions,
* les interactions avec la base de données,
* la logique métier.

### Architecture backend

Le backend utilisera une architecture inspirée du modèle MVC :

* Controllers
* Models
* Routes
* Middleware
* Services

---

## Frontend

### HTML5

Structure des pages.

### TailwindCSS

Utilisé pour :

* le responsive design,
* la rapidité de développement,
* la cohérence visuelle,
* la création d’une interface moderne.

### JavaScript

Utilisé pour :

* les interactions dynamiques,
* les appels API,
* les mises à jour de contenu sans rechargement,
* les notifications.

---

## Base de données

### MySQL

Utilisée pour stocker :

* les utilisateurs,
* les équipes,
* les builds,
* les perks,
* les invitations,
* les commentaires,
* les favoris.

---

# Fonctionnalités principales

# 1. Authentification utilisateur

## Inscription

Un utilisateur pourra créer un compte avec :

* pseudo,
* email,
* mot de passe.

### Contraintes

* Email unique.
* Mot de passe sécurisé.
* Validation des données.

---

## Connexion

L’utilisateur pourra se connecter avec :

* email,
* mot de passe.

### Sécurité

* Hashage des mots de passe.
* Gestion des sessions.
* Protection contre les injections SQL.

---

## Déconnexion

L’utilisateur pourra fermer sa session.

---

# 2. Gestion du profil utilisateur

Chaque utilisateur disposera d’un profil contenant :

* pseudo,
* avatar,
* biographie,
* statistiques,
* builds créés,
* équipes rejointes.

L’utilisateur pourra :

* modifier ses informations,
* changer son mot de passe,
* supprimer son compte.

---

# 3. Système de builds

## Création de builds

L’utilisateur pourra créer des builds contenant :

### Survivor

* 4 perks,
* 1 item,
* 2 add-ons,
* 1 offering.

### Killer

* 4 perks,
* 2 add-ons,
* 1 offering.

---

## Informations d’un build

Chaque build possédera :

* un titre,
* une description,
* un créateur,
* une date de création,
* une visibilité,
* des tags.

---

## Visibilité des builds

Un build pourra être :

* public,
* privé,
* réservé à une équipe.

---

## Gestion des builds

L’utilisateur pourra :

* créer,
* modifier,
* supprimer,
* consulter,
* partager ses builds.

---

# 4. Système d’équipes

## Création d’équipe

Un utilisateur pourra créer une équipe avec :

* nom,
* description,
* logo.

---

## Gestion des membres

Les équipes disposeront d’un système de rôles.

### Rôles disponibles

#### Capitaine

Permissions :

* supprimer l’équipe,
* promouvoir des membres,
* inviter des joueurs,
* supprimer des membres,
* gérer les builds d’équipe.

#### Manager

Permissions :

* inviter des membres,
* gérer certains builds,
* organiser les stratégies.

#### Membre

Permissions :

* consulter les builds d’équipe,
* proposer des builds,
* commenter.

---

# 5. Système d’invitations

## Invitation d’un joueur

Le capitaine ou manager pourra inviter un joueur via :

* pseudo,
* email.

---

## Réception d’une invitation

Le joueur recevra une notification contenant :

* le nom de l’équipe,
* le rôle proposé,
* la date d’invitation.

---

## Réponse à l’invitation

Le joueur pourra :

* accepter,
* refuser.

---

## Gestion des invitations

Une invitation possédera un statut :

* pending,
* accepted,
* declined,
* expired.

---

# 6. Dashboard utilisateur

Chaque utilisateur disposera d’un tableau de bord personnalisé.

## Informations affichées

* builds créés,
* builds favoris,
* invitations reçues,
* équipes rejointes,
* statistiques.

---

# 7. Dashboard équipe

Chaque équipe disposera d’un espace privé.

## Informations affichées

* membres,
* builds d’équipe,
* statistiques,
* invitations envoyées,
* activité récente.

---

# 8. Recherche et filtrage

Le système devra permettre de rechercher :

* des builds,
* des joueurs,
* des perks,
* des équipes.

---

## Filtres disponibles

* type de build,
* visibilité,
* tags,
* popularité,
* date.

---

# 9. Favoris

Un utilisateur pourra :

* ajouter un build en favori,
* consulter ses favoris,
* retirer un favori.

---

# 10. Commentaires

Les utilisateurs pourront commenter des builds publics.

---

# 11. Système de tags et synergies

Les builds pourront posséder des tags :

* stealth,
* anti-tunnel,
* gen rush,
* altruism,
* chase.

Le système analysera les synergies entre perks afin de proposer :

* un score de compatibilité,
* des recommandations.

---

# 12. Générateur aléatoire

L’application proposera un générateur de builds aléatoires.

## Modes disponibles

* build fun,
* build compétitif,
* no meta,
* challenge.

---

# 13. Responsive Design

L’application devra être entièrement responsive.

Compatibilité :

* ordinateur,
* tablette,
* smartphone.

---

# Sécurité

## Sécurité des données

L’application devra intégrer :

* hashage des mots de passe,
* validation des formulaires,
* protection SQL,
* gestion sécurisée des sessions,
* vérification des permissions.

---

## Permissions

Les permissions seront gérées selon :

* le rôle utilisateur,
* le rôle dans une équipe,
* la visibilité des builds.

---

# Architecture du projet

## Structure backend

```txt
backend/
│
├── controllers/
├── models/
├── middleware/
├── routes/
├── services/
├── config/
└── utils/
```

---

## Structure frontend

```txt
frontend/
│
├── assets/
├── css/
├── js/
├── pages/
└── components/
```

---

# Structure de la base de données

## users

```sql
id
username
email
password
avatar
bio
role
created_at
```

---

## teams

```sql
id
name
description
logo
owner_id
created_at
```

---

## team_members

```sql
team_id
user_id
team_role
joined_at
```

---

## team_invitations

```sql
id
team_id
sender_id
receiver_id
status
created_at
expires_at
```

---

## builds

```sql
id
user_id
team_id
title
description
visibility
build_type
created_at
```

---

## perks

```sql
id
name
description
category
icon
```

---

## build_perks

```sql
build_id
perk_id
```

---

## comments

```sql
id
user_id
build_id
content
created_at
```

---

## favorites

```sql
user_id
build_id
```

---

# API REST

## Endpoints principaux

### Authentification

```txt
POST /api/register
POST /api/login
POST /api/logout
```

---

### Builds

```txt
GET /api/builds
POST /api/builds
PUT /api/builds/{id}
DELETE /api/builds/{id}
```

---

### Teams

```txt
GET /api/teams
POST /api/teams
POST /api/team/invite
POST /api/team/accept
```

---

# Méthodologie de développement

## Gestion de projet

Le projet sera développé de manière progressive avec :

* organisation par fonctionnalités,
* versionning Git,
* branches dédiées,
* commits réguliers.

---

## Étapes de développement

### Phase 1

* Conception UI/UX
* Architecture du projet
* Base de données

### Phase 2

* Authentification
* Gestion utilisateurs

### Phase 3

* CRUD builds
* Dashboard utilisateur

### Phase 4

* Système d’équipes
* Invitations
* Permissions

### Phase 5

* Recherche
* Favoris
* Commentaires

### Phase 6

* Responsive
* Optimisations
* Sécurité
* Déploiement

---

# Design et UX

## Direction artistique

L’interface utilisera :

* un thème sombre,
* des couleurs inspirées de Dead by Daylight,
* des animations légères,
* des cartes interactives,
* des effets visuels modernes.

---

# Performances

Le projet devra :

* charger rapidement,
* optimiser les images,
* limiter les requêtes inutiles,
* proposer une navigation fluide.

---

# Livrables

Le projet devra fournir :

* le code source frontend,
* le code source backend,
* l’export SQL,
* une documentation utilisateur,
* une documentation technique,
* un support de soutenance.

---

# Déploiement

Le projet pourra être déployé sur :

* VPS,
* hébergement mutualisé,
* Docker,
* ou plateforme cloud.

---

# Difficultés techniques prévues

Les principales difficultés identifiées sont :

* la gestion des permissions,
* la sécurité des accès,
* la logique relationnelle SQL,
* le responsive design,
* la gestion des builds collaboratifs.

---

# Évolutions futures

Le projet pourra évoluer avec :

* statistiques avancées,
* API officielle DBD,
* système de notifications avancé,
* mode tournoi,
* historique des patchs,
* recommandations intelligentes.

---

# Conclusion

BeyondFog est une application web communautaire et compétitive destinée aux joueurs de Dead by Daylight.

Le projet combine :

* développement backend,
* architecture frontend moderne,
* sécurité,
* gestion de base de données,
* UX/UI,
* logique métier avancée.

L’objectif est de proposer une plateforme complète, moderne et responsive répondant aux besoins des joueurs souhaitant organiser leurs builds et leurs stratégies en équipe.
