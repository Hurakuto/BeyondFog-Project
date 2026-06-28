<?php

namespace Models;

use DateTime;

class Notification
{
    private ?int $id;
    private int $user_id;
    private string $type;
    private string $title;
    private string $message;
    private ?string $data;
    private bool $is_read;
    private ?DateTime $created_at;

    public function __construct(
        int $user_id,
        string $type,
        string $title,
        string $message,
        ?string $data = null,
        bool $is_read = false,
        ?DateTime $created_at = null,
        ?int $id = null
    ) {
        $this->user_id = $user_id;
        $this->type = $type;
        $this->title = $title;
        $this->message = $message;
        $this->data = $data;
        $this->is_read = $is_read;
        $this->created_at = $created_at ?? new DateTime();
        $this->id = $id;
    }

    public function getId(): ?int { return $this->id; }
    public function getUser_id(): int { return $this->user_id; }
    public function getType(): string { return $this->type; }
    public function getTitle(): string { return $this->title; }
    public function getMessage(): string { return $this->message; }
    public function getData(): ?string { return $this->data; }
    public function getParsedData(): ?array { return $this->data ? json_decode($this->data, true) : null; }
    public function isRead(): bool { return $this->is_read; }
    public function getCreated_at(): ?DateTime { return $this->created_at; }

    public function setIsRead(bool $is_read): void { $this->is_read = $is_read; }

    public function toArray(): array
    {
        return [
            'id' => $this->id,
            'user_id' => $this->user_id,
            'type' => $this->type,
            'title' => $this->title,
            'message' => $this->message,
            'data' => $this->getParsedData(),
            'is_read' => $this->is_read,
            'created_at' => $this->created_at ? $this->created_at->format('Y-m-d H:i:s') : null
        ];
    }
}
