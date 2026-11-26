<?php
require_once 'config.php';

const LEADERBOARD_LIMIT = 20;

// Players ranked by total points, ties share a place. The logged-in player's row is always included, even outside the top.
function leaderboard_fetch(PDO $dbh, int $user_id): array
{
    $sth = $dbh->prepare(
        'SELECT `user_id`, `username`, `total_points`, `games_played`, `wins`, `place`
         FROM (
             SELECT u.`id` AS `user_id`,
                    u.`username`,
                    SUM(g.`points`) AS `total_points`,
                    COUNT(*) AS `games_played`,
                    SUM(g.`victory`) AS `wins`,
                    RANK() OVER (ORDER BY SUM(g.`points`) DESC) AS `place`
             FROM `games` g
             JOIN `users` u ON u.`id` = g.`user_id`
             GROUP BY u.`id`, u.`username`
         ) AS ranked
         WHERE `place` <= :limit OR `user_id` = :user_id
         ORDER BY `place`, `username`'
    );
    $sth->bindValue(':limit', LEADERBOARD_LIMIT, PDO::PARAM_INT);
    $sth->bindValue(':user_id', $user_id, PDO::PARAM_INT);
    $sth->execute();

    $rows = [];
    foreach ($sth->fetchAll() as $r) {
        $games = (int) $r['games_played'];
        $rows[] = [
            'place'    => (int) $r['place'],
            'username' => $r['username'],
            'points'   => (int) $r['total_points'],
            'games'    => $games,
            'win_rate' => (int) round((int) $r['wins'] / $games * 100),
            'is_you'   => (int) $r['user_id'] === $user_id,
        ];
    }
    return $rows;
}

$leaderboard_error = '';
$leaderboard = [];
try {
    $leaderboard = leaderboard_fetch($dbh, (int) ($_SESSION['user_id'] ?? 0));
} catch (PDOException $e) {
    $leaderboard_error = 'Something went wrong with the database.';
}
