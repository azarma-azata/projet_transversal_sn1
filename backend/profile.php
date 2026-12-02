<?php
require_once 'config.php';

// ?username= shows that player's profile to anyone; without it the page is the logged-in player's own.
$username = is_string($_GET['username'] ?? null) ? trim($_GET['username']) : '';

if ($username === '' && !isset($_SESSION['user_id'])) {
    header('Location: login.php');
    exit;
}

const PROFILE_RECENT_GAMES = 10;

function profile_find_user(PDO $dbh, string $username): ?int
{
    $sth = $dbh->prepare('SELECT `id` FROM `users` WHERE `username` = :username');
    $sth->execute(['username' => $username]);
    $id = $sth->fetchColumn();
    return $id === false ? null : (int) $id;
}

function profile_stats(PDO $dbh, int $user_id): ?array
{
    $sth = $dbh->prepare(
        'SELECT u.`username`, u.`created_at`,
                COUNT(g.`id`) AS `games_played`,
                COALESCE(SUM(g.`victory`), 0) AS `wins`,
                COALESCE(SUM(g.`points`), 0) AS `total_points`,
                COALESCE(MAX(g.`points`), 0) AS `best_game`
         FROM `users` u
         LEFT JOIN `games` g ON g.`user_id` = u.`id`
         WHERE u.`id` = :user_id
         GROUP BY u.`id`, u.`username`, u.`created_at`'
    );
    $sth->bindValue(':user_id', $user_id, PDO::PARAM_INT);
    $sth->execute();
    $r = $sth->fetch();
    if (!$r) {
        return null;
    }

    $games  = (int) $r['games_played'];
    $wins   = (int) $r['wins'];
    $points = (int) $r['total_points'];

    $place = null;
    if ($games > 0) {
        $sth = $dbh->prepare('SELECT COUNT(*) + 1 FROM (SELECT `user_id` FROM `games` GROUP BY `user_id` HAVING SUM(`points`) > :points) AS better');
        $sth->bindValue(':points', $points, PDO::PARAM_INT);
        $sth->execute();
        $place = (int) $sth->fetchColumn();
    }

    return [
        'username'  => $r['username'],
        'since'     => substr($r['created_at'], 0, 10),
        'games'     => $games,
        'wins'      => $wins,
        'losses'    => $games - $wins,
        'win_rate'  => $games > 0 ? (int) round($wins / $games * 100) : 0,
        'points'    => $points,
        'best_game' => (int) $r['best_game'],
        'place'     => $place,
    ];
}

function profile_recent_games(PDO $dbh, int $user_id): array
{
    $sth = $dbh->prepare(
        'SELECT g.`created_at`, g.`victory`, g.`attempts`, g.`points`, w.`word`, w.`difficulty`
         FROM `games` g
         LEFT JOIN `words` w ON w.`id` = g.`word_id`
         WHERE g.`user_id` = :user_id
         ORDER BY g.`created_at` DESC, g.`id` DESC
         LIMIT :limit'
    );
    $sth->bindValue(':user_id', $user_id, PDO::PARAM_INT);
    $sth->bindValue(':limit', PROFILE_RECENT_GAMES, PDO::PARAM_INT);
    $sth->execute();

    $games = [];
    foreach ($sth->fetchAll() as $r) {
        $games[] = [
            'date'       => substr($r['created_at'], 0, 16),
            'word'       => $r['word'] ?? '-',
            'difficulty' => $r['difficulty'] ?? 'easy',
            'won'        => (bool) $r['victory'],
            'attempts'   => (int) $r['attempts'],
            'points'     => (int) $r['points'],
        ];
    }
    return $games;
}

$profile_error = '';
$stats = null;
$recent = [];
try {
    $user_id = $username === '' ? (int) $_SESSION['user_id'] : profile_find_user($dbh, $username);
    $stats = $user_id === null ? null : profile_stats($dbh, $user_id);
    if ($stats !== null) {
        $recent = profile_recent_games($dbh, $user_id);
    } elseif ($username === '') {
        unset($_SESSION['user_id'], $_SESSION['username']);
        header('Location: login.php');
        exit;
    } else {
        http_response_code(404);
        $profile_error = 'Player not found.';
    }
} catch (PDOException $e) {
    $profile_error = 'Something went wrong with the database.';
}
