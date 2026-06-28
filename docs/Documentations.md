# Technical Documentation - Beyond Fog

## Architecture
The project follows an MVC (Model-View-Controller) architecture coupled with a set of REST APIs for dynamic frontend interaction.

- **Backend**: PHP 8.2+
- **Frontend**: HTML5, JavaScript (ES6+), Tailwind CSS
- **Database**: MySQL (via PDO)

## Folder Structure
- `/backend`: Contains all server-side logic.
  - `/controllers`: Handles HTTP requests, validates data, and calls managers.
  - `/managers`: Manages database access (Data Access Object) for each entity.
  - `/models`: Business classes (User, Build, Perk, etc.).
  - `/routes`: Definition of API and Web routes.
  - `/middleware`: Filters such as authentication (`AuthMiddleware`).
- `/frontend`: Contains views and public assets.
  - `/pages`: `.phtml` files rendered by the `ViewController`.
  - `/partials`: Reusable components (navbar, footer, cards).
  - `/js`: JavaScript scripts that call the API.
  - `/css`: Style files (progressively replaced by Tailwind CSS).
- `/docs`: Project documentation.

## How Routes Work
Routes are handled by the `backend/core/Router.php` file.
There are two main files to register routes:
- `backend/routes/Web.php` : Routes returning HTML.
- `backend/routes/API.php` : Routes returning JSON.

## Database (PDO)
Interaction with the database is done exclusively via the classes in the `managers` folder. The abstract class `AbstractManager` initializes the PDO connection and helps prevent SQL injections by using `prepare()` and `execute()`.

## Core Features
- **Authentication**: Handled via PHP sessions (`$_SESSION['user_id']`). Passwords are hashed (`password_hash`).
- **Build Creation**: Backend validation (minimum number of perks). A build includes Perks, and optionally an Item, Addons, or an Offering.
- **Synergies**: `SynergyService.php` calculates a score based on predefined combinations and perk attributes.
- **Global Search**: Search by player name, team name, perk name, addon.
- **Notification System**: Handled via frontend polling to `/api/notifications/unread-count`.

## Setup
1. Clone the repository
2. Import `beyondfog.sql` into MySQL (default user: root, password: empty)
3. Run via XAMPP/WAMP (htdocs) or `php -S localhost:8000`
4. Update `$basePath` if the project is not at the root.
