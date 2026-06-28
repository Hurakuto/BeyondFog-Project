<?php

namespace Models;

class Tag {
    public function __construct(
        private string $name,
        private ?string $created_at = null,
        private ?int $id = null,
        private ?string $author = null
    ) {}

    public function getId(): ?int {
        return $this->id;
    }

    public function setId(?int $id): self {
        $this->id = $id;
        return $this;
    }

    public function getName(): string {
        return $this->name;
    }

    public function setName(string $name): self {
        $this->name = $name;
        return $this;
    }

    public function getCreatedAt(): ?string {
        return $this->created_at;
    }

    public function setCreatedAt(?string $created_at): self {
        $this->created_at = $created_at;
        return $this;
    }

    public function getAuthor(): ?string {
        return $this->author;
    }

    public function setAuthor(?string $author): self {
        $this->author = $author;
        return $this;
    }

    public function toArray(): array {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'created_at' => $this->created_at,
            'author' => $this->author
        ];
    }
}
