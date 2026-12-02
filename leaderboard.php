<?php require 'backend/leaderboard.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leaderboard - Pendu</title>
    <link rel="stylesheet" href="css/background.css">
    <link rel="stylesheet" href="css/leaderboard.css">
</head>
<body>
    <div class="stars"></div>
    <?php require 'header.php'; ?>
    <main class="leaderboard">
        <h1>Leaderboard</h1>

        <?php if ($leaderboard_error !== ''): ?>
            <p class="leaderboard-error" role="alert"><?= htmlspecialchars($leaderboard_error, ENT_QUOTES, 'UTF-8') ?></p>
        <?php elseif ($leaderboard === []): ?>
            <p class="leaderboard-note">No games played yet. <a href="game.php">Be the first!</a></p>
        <?php else: ?>
            <div class="leaderboard-panel">
                <table>
                    <thead>
                        <tr>
                            <th scope="col">#</th>
                            <th scope="col">Player</th>
                            <th scope="col">Points</th>
                            <th scope="col">Games</th>
                            <th scope="col">Win rate</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($leaderboard as $row): ?>
                            <?php if ($row['place'] > LEADERBOARD_LIMIT): ?>
                                <tr class="leaderboard-gap" aria-hidden="true"><td colspan="5">...</td></tr>
                            <?php endif; ?>
                            <tr class="place--<?= $row['place'] ?><?= $row['is_you'] ? ' leaderboard-you' : '' ?>">
                                <td><?= $row['place'] ?></td>
                                <td><a href="profile.php?username=<?= urlencode($row['username']) ?>"><?= htmlspecialchars($row['username'], ENT_QUOTES, 'UTF-8') ?></a></td>
                                <td><?= $row['points'] ?></td>
                                <td><?= $row['games'] ?></td>
                                <td><?= $row['win_rate'] ?>%</td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>

        <?php if (!isset($_SESSION['user_id'])): ?>
            <p class="leaderboard-note"><a href="login.php">Log in</a> to get your games on the board.</p>
        <?php endif; ?>
    </main>
</body>
</html>
