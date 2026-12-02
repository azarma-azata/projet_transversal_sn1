<?php require_once 'backend/config.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Pendu</title>
    <link rel="stylesheet" href="css/background.css">
    <link rel="stylesheet" href="css/index.css">
</head>
<body>
    <div class="stars"></div>
    <?php require 'header.php'; ?>

    <main class="home">
        <section class="home-panel home-hero">
            <h1>Save the Constellations</h1>
            <p class="home-intro">Guess the hidden word letter by letter before every star fades into the dark.</p>
            <div class="home-actions">
                <a href="game.php" class="home-btn home-btn--primary">Play</a>
                <?php if (isset($_SESSION['user_id'])): ?>
                    <a href="profile.php" class="home-btn">My Profile</a>
                <?php else: ?>
                    <a href="login.php" class="home-btn">Log in</a>
                <?php endif; ?>
            </div>
        </section>

        <h2>Game Rules</h2>

        <section class="home-panel">
            <h3>1. Pick a Constellation</h3>
            <p>Each constellation corresponds to a difficulty tier (<strong>Easy</strong>, <strong>Medium</strong>, or <strong>Hard</strong>) and a set of secret words.</p>
            <p>Every shining star in the constellation represents a <strong>life</strong>: the fewer stars it has, the harder the word and the greater the reward.</p>
        </section>

        <section class="home-panel">
            <h3>2. Reveal the Word</h3>
            <ul class="home-list">
                <li><strong>Correct letter:</strong> All occurrences of that letter appear in the word.</li>
                <li><strong>Wrong letter:</strong> One star goes dim and you lose <strong>1 life</strong>.</li>
                <li><strong>Already tried:</strong> Letters you already guessed are disabled and never cost a life.</li>
                <li><strong>Victory:</strong> Uncover the full word before the last star goes out.</li>
                <li><strong>Defeat:</strong> If all stars go dark, the constellation vanishes and the secret word is revealed.</li>
            </ul>
        </section>

        <section class="home-panel">
            <h3>3. Scoring &amp; Leaderboard</h3>
            <p>Winning a game awards points based on your remaining stars, the length of the word, and the constellation's difficulty multiplier:</p>

            <p class="home-formula">((Lives left &times; 10) + (Word length &times; 5)) &times; Multiplier</p>

            <dl class="home-multipliers">
                <div>
                    <dt>Easy</dt>
                    <dd class="difficulty--easy">&times;1.0</dd>
                </div>
                <div>
                    <dt>Medium</dt>
                    <dd class="difficulty--medium">&times;1.5</dd>
                </div>
                <div>
                    <dt>Hard</dt>
                    <dd class="difficulty--hard">&times;3.0</dd>
                </div>
            </dl>

            <p class="home-note">
                Losing a game grants <strong>0 points</strong>.
                <?php if (!isset($_SESSION['user_id'])): ?>
                    <a href="register.php">Create an account</a> or <a href="login.php">log in</a> to record your games and appear on the <a href="leaderboard.php">Leaderboard</a>.
                <?php else: ?>
                    All your finished games are automatically saved to your <a href="profile.php">Profile</a> and ranked on the <a href="leaderboard.php">Leaderboard</a>.
                <?php endif; ?>
            </p>
        </section>
    </main>
</body>
</html>