<?php

namespace Controllers;

use Managers\CommentManager;
use Managers\UserManager;
use Models\Comment;
use Middleware\AuthMiddleware;

class CommentController extends AbstractController {
    private $commentManager;
    private $userManager;

    public function __construct() {
        $this->commentManager = new CommentManager();
        $this->userManager = new UserManager();
    }

    public function getForBuild($params) {
        $buildId = (int)$params['build_id'];

        try {
            $comments = $this->commentManager->findByBuildId($buildId);
            $commentArray = [];

            foreach ($comments as $comment) {
                $user = $this->userManager->findById($comment->getUser_id());
                $commentData = $comment->toArray();
                if ($user) {
                    $commentData['username'] = $user->getUsername();
                    $commentData['avatar'] = $user->getAvatar();
                } else {
                    $commentData['username'] = 'Utilisateur supprimé';
                    $commentData['avatar'] = 'default_avatar.webp';
                }
                $commentArray[] = $commentData;
            }

            return $this->json(['comments' => $commentArray], 200);
        } catch (\Exception $e) {
            return $this->json(['error' => 'Erreur lors de la récupération des commentaires.'], 500);
        }
    }

    public function create($params)
    {
        $userId = AuthMiddleware::requireLogin();
        $data = json_decode(file_get_contents('php://input'), true);

        if (!isset($data['build_id']) || !isset($data['content']) || trim($data['content']) === '') {
            return $this->json(['error' => 'Le build_id et le contenu sont obligatoires.'], 400);
        }

        $buildId = (int)$data['build_id'];
        $comment = new Comment($userId, $buildId, trim($data['content']), new \DateTime());

        try {
            if ($this->commentManager->create($comment)) {
                // Retrieve the build to find the owner
                $buildManager = new \Managers\BuildManager();
                $build = $buildManager->findById($buildId);
                
                if ($build && $build->getUser_id() !== $userId) {
                    // Notifier le propriétaire du build
                    $notificationManager = new \Managers\NotificationManager();
                    $userManager = new \Managers\UserManager();
                    $commenter = $userManager->findById($userId);
                    $commenterName = $commenter ? $commenter->getUsername() : 'Un membre';
                    
                    $notificationManager->create(new \Models\Notification(
                        $build->getUser_id(),
                        'new_comment',
                        'Nouveau commentaire',
                        "{$commenterName} a commenté votre build '{$build->getTitle()}'.",
                        json_encode(['build_id' => $buildId])
                    ));
                }

                // Retrieve the freshly created comment
                $comments = $this->commentManager->findByBuildId($buildId);
                $newComment = $comments[0] ?? null;

                if ($newComment) {
                    return $this->json([
                        'message' => 'Commentaire ajouté avec succès.',
                        'comment' => $newComment->toArray()
                    ], 201);
                }
            }

            return $this->json(['error' => 'Erreur lors de l\'ajout du commentaire.'], 500);
        } catch (\Exception $e) {
            return $this->json(['error' => $e->getMessage()], 500);
        }
    }
}
