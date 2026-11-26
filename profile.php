<?php require 'backend/profile.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - Pendu</title>
    <link rel="stylesheet" href="css/background.css">
    <link rel="stylesheet" href="css/profile.css">
</head>
<body>
    <div class="stars"></div>
    <?php require 'header.php'; ?>
    <main class="profile">
        <?php if ($profile_error !== ''): ?>
            <p class="profile-error" role="alert"><?= htmlspecialchars($profile_error, ENT_QUOTES, 'UTF-8') ?></p>
        <?php else: ?>
            <h1><?= htmlspecialchars($stats['username'], ENT_QUOTES, 'UTF-8') ?></h1>
            <p class="profile-since">Member since <?= $stats['since'] ?></p>

            <dl class="profile-stats">
                <div>
                    <dt>Leaderboard</dt>
                    <dd><?= $stats['place'] === null ? '-' : '#' . $stats['place'] ?></dd>
                </div>
                <div>
                    <dt>Points</dt>
                    <dd><?= $stats['points'] ?></dd>
                </div>
                <div>
                    <dt>Games</dt>
                    <dd><?= $stats['games'] ?></dd>
                </div>
                <div>
                    <dt>Wins / losses</dt>
                    <dd><?= $stats['wins'] ?> / <?= $stats['losses'] ?></dd>
                </div>
                <div>
                    <dt>Win rate</dt>
                    <dd><?= $stats['win_rate'] ?>%</dd>
                </div>
                <div>
                    <dt>Best game</dt>
                    <dd><?= $stats['best_game'] ?></dd>
                </div>
            </dl>

            <h2>Recent games</h2>
            <?php if ($recent === []): ?>
                <p class="profile-note">No games yet. <a href="game.php">Play your first one!</a></p>
            <?php else: ?>
                <div class="profile-panel">
                    <table>
                        <thead>
                            <tr>
                                <th scope="col">Date</th>
                                <th scope="col">Word</th>
                                <th scope="col">Difficulty</th>
                                <th scope="col">Result</th>
                                <th scope="col">Tries</th>
                                <th scope="col">Points</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($recent as $g): ?>
                                <tr class="difficulty--<?= $g['difficulty'] ?>">
                                    <td><?= $g['date'] ?></td>
                                    <td><?= htmlspecialchars($g['word'], ENT_QUOTES, 'UTF-8') ?></td>
                                    <td><?= ucfirst($g['difficulty']) ?></td>
                                    <td class="<?= $g['won'] ? 'result--won' : 'result--lost' ?>"><?= $g['won'] ? 'Won' : 'Lost' ?></td>
                                    <td><?= $g['attempts'] ?></td>
                                    <td><?= $g['points'] ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        <?php endif; ?>
    </main>
</body>
</html>
