<?php
namespace Managers;

use Models\User;
use DateTime;

class UserManager extends AbstractManager
{
    public function findByEmail(string $email): ?User
    {
        $query = $this->db->prepare("SELECT * FROM users WHERE email = :email");
        $query->execute(['email' => $email]);
        $data = $query->fetch();

        if (!$data) {
            return null;
        }

        return new User(
            $data['username'],
            $data['email'],
            $data['password'],
            (bool) $data['is_verified'],
            $data['verification_code'] ?? null,
            $data['avatar'] ?? 'default_avatar.webp',
            $data['bio'] ?? null,
            $data['role'],
            new DateTime($data['created_at']),
            new DateTime($data['updated_at']),
            (int) $data['id']
        );
    }

    public function findByUsername(string $username): ?User
    {
        $query = $this->db->prepare("SELECT * FROM users WHERE username = :username");
        $query->execute(['username' => $username]);
        $data = $query->fetch();

        if (!$data) {
            return null;
        }

        return new User(
            $data['username'],
            $data['email'],
            $data['password'],
            (bool) $data['is_verified'],
            $data['verification_code'] ?? null,
            $data['avatar'] ?? 'default_avatar.webp',
            $data['bio'] ?? null,
            $data['role'],
            new DateTime($data['created_at']),
            new DateTime($data['updated_at']),
            (int) $data['id']
        );
    }

    public function findById(int $id): ?User
    {
        $query = $this->db->prepare("SELECT * FROM users WHERE id = :id");
        $query->execute(['id' => $id]);
        $data = $query->fetch();

        if (!$data) {
            return null;
        }

        return new User(
            $data['username'],
            $data['email'],
            $data['password'],
            (bool) $data['is_verified'],
            $data['verification_code'] ?? null,
            $data['avatar'] ?? 'default_avatar.webp',
            $data['bio'] ?? null,
            $data['role'],
            new DateTime($data['created_at']),
            new DateTime($data['updated_at']),
            (int) $data['id']
        );
    }

    public function create(array $data): ?User
    {
        $query = $this->db->prepare("INSERT INTO users (username, email, password, verification_code) VALUES (:username, :email, :password, :verification_code)");
        $success = $query->execute([
            'username' => $data['username'],
            'email' => $data['email'],
            'password' => $data['password'],
            'verification_code' => $data['verification_code'] ?? null
        ]);

        if ($success) {
            return $this->findByEmail($data['email']);
        }

        return null;
    }

    public function verifyUser(string $email, string $code): bool
    {
        $query = $this->db->prepare("UPDATE users SET is_verified = 1, verification_code = NULL WHERE email = :email AND verification_code = :code");
        $query->execute([
            'email' => $email,
            'code' => $code
        ]);

        return $query->rowCount() > 0;
    }

    public function update(User $user): bool
    {
        $query = $this->db->prepare("UPDATE users SET username = :username, email = :email, password = :password, role = :role, is_verified = :is_verified, avatar = :avatar, bio = :bio, updated_at = NOW() WHERE id = :id");
        return $query->execute([
            'username' => $user->getUsername(),
            'email' => $user->getEmail(),
            'password' => $user->getPassword(),
            'role' => $user->getRole(),
            'is_verified' => $user->isVerified() ? 1 : 0,
            'avatar' => $user->getAvatar(),
            'bio' => $user->getBio(),
            'id' => $user->getId()
        ]);
    }

    public function findAll(): array
    {
        $query = $this->db->prepare('SELECT * FROM users ORDER BY username');
        $query->execute();
        $items = $query->fetchAll();
        $users = [];
        foreach ($items as $item) {
            $users[] = new User(
                $item['username'],
                $item['email'],
                $item['password'],
                (bool)$item['is_verified'],
                $item['verification_code'] ?? null,
                $item['avatar'] ?? null,
                $item['bio'] ?? null,
                $item['role'],
                new DateTime($item['created_at']),
                new DateTime($item['updated_at']),
                (int)$item['id']
            );
        }
        return $users;
    }
}