<?php

namespace Services;

use Managers\PerkManager;

class SynergyService
{
    private PerkManager $perkManager;

    public function __construct()
    {
        $this->perkManager = new PerkManager();
    }

    /**
     * Calculates a synergy score (0-100) based on shared tags.
     */
    public function calculateBuildSynergy(array $perkIds): array
    {
        if (empty($perkIds)) {
            return ['score' => 0, 'details' => []];
        }

        $perks = [];
        foreach ($perkIds as $id) {
            $p = $this->perkManager->findById((int)$id);
            if ($p) {
                $perks[] = $p;
            }
        }

        $score = 0;
        $tagCounts = [];
        $details = [];

        foreach ($perks as $perk) {
            $tags = $perk->getTags() ?: [];
            foreach ($tags as $tag) {
                if (!isset($tagCounts[$tag])) {
                    $tagCounts[$tag] = 0;
                }
                $tagCounts[$tag]++;
            }
        }

        foreach ($tagCounts as $tag => $count) {
            if ($count > 1) {
                if ($tag === 'Exhaustion') {
                    // Two exhaustion perks = anti-synergy
                    $score -= 30 * ($count - 1);
                    $details[] = "Anti-synergy: Multiple Exhaustion perks!";
                } else {
                    // Positive synergy
                    $score += 20 * ($count - 1);
                    $details[] = "Synergy found: $tag ($count perks)";
                }
            }
        }

        // Base score is 20 for having perks, cap at 100, min 0
        $finalScore = max(0, min(100, 20 + $score));

        if (empty($details)) {
            $details[] = "No specific synergies found yet.";
        }

        return [
            'score' => $finalScore,
            'details' => $details,
            'tagCounts' => $tagCounts
        ];
    }

    /**
     * Recommends perks that share tags with current build but avoids bad synergies.
     */
    public function getRecommendations(array $currentPerkIds, string $category, int $limit = 3): array
    {
        if (empty($currentPerkIds)) {
            // Recommend some popular ones if empty (for now random)
            $all = $this->perkManager->findByCategory($category);
            shuffle($all);
            return array_slice($all, 0, $limit);
        }

        // 1. Get current tags
        $currentTags = [];
        $hasExhaustion = false;

        foreach ($currentPerkIds as $id) {
            $p = $this->perkManager->findById((int)$id);
            if ($p) {
                $tags = $p->getTags() ?: [];
                foreach ($tags as $tag) {
                    $currentTags[$tag] = true;
                    if ($tag === 'Exhaustion') {
                        $hasExhaustion = true;
                    }
                }
            }
        }

        if (empty($currentTags)) {
            // No tags to match
            $all = $this->perkManager->findByCategory($category);
            shuffle($all);
            return array_slice($all, 0, $limit);
        }

        // 2. Score all perks based on tag overlap
        $allPerks = $this->perkManager->findByCategory($category);
        $scoredPerks = [];

        foreach ($allPerks as $perk) {
            // Skip already selected
            if (in_array($perk->getId(), $currentPerkIds)) {
                continue;
            }

            $tags = $perk->getTags() ?: [];
            if (empty($tags)) {
                continue;
            }

            $overlapScore = 0;
            $badSynergy = false;

            foreach ($tags as $tag) {
                if ($tag === 'Exhaustion' && $hasExhaustion) {
                    $badSynergy = true;
                }
                if (isset($currentTags[$tag])) {
                    $overlapScore++;
                }
            }

            if (!$badSynergy && $overlapScore > 0) {
                $scoredPerks[] = [
                    'perk' => $perk,
                    'score' => $overlapScore
                ];
            }
        }

        // Sort by score DESC
        usort($scoredPerks, function($a, $b) {
            return $b['score'] <=> $a['score'];
        });

        $recommendations = array_map(function($item) {
            return $item['perk'];
        }, array_slice($scoredPerks, 0, $limit));

        // Fill with random if not enough
        if (count($recommendations) < $limit) {
            $all = $this->perkManager->findByCategory($category);
            shuffle($all);
            foreach ($all as $p) {
                if (count($recommendations) >= $limit) break;
                if (!in_array($p->getId(), $currentPerkIds) && !in_array($p, $recommendations, true)) {
                    $recommendations[] = $p;
                }
            }
        }

        return $recommendations;
    }
}
