# Jeu du pendu - Save the Constellations

Jeu du pendu en ligne réalisé dans le cadre du projet transversal (formation développement web). Chaque vie est une étoile d'une constellation : chaque erreur en éteint une, et la partie est perdue quand la constellation s'éteint.

Le cahier des charges est dans [`doc/projet final.pdf`](doc/projet%20final.pdf). L'interface du jeu est en anglais.

## Fonctionnalités

- Inscription et connexion, avec un mot de passe conforme aux recommandations de la CNIL
- Trois niveaux de difficulté, chacun avec sa propre liste de mots stockée en base
- Score calculé selon les vies restantes, la longueur du mot et la difficulté
- Résultats enregistrés en base pour les joueurs connectés
- Classement calculé dynamiquement à partir des parties enregistrées
- Profil de chaque joueur : statistiques et 10 dernières parties
- Règles du jeu et barème sur la page d'accueil

## Installation

### Prérequis

- Apache avec PHP 8.0 ou plus, et MariaDB 10.2+ ou MySQL 8.0+ (le classement utilise `RANK() OVER`). WAMP et phpMyAdmin conviennent.
- Le projet a été développé avec PHP 8.3 et MariaDB 10.11.

### Étapes

1. Placer le projet dans le dossier web d'Apache sous le nom `projet_transversal_sn1` (par exemple `C:\wamp64\www\projet_transversal_sn1`). Ce nom est utilisé par le `.htaccess` racine pour les pages d'erreur 403 et 404 : s'il change, adapter les deux chemins `ErrorDocument`.
2. Dans phpMyAdmin, créer une base nommée `pendu` (interclassement `utf8mb4_unicode_ci`).
3. Importer `sql/pendu.sql` dans cette base, qui doit être vide. Le script crée les tables `users`, `games`, `words` et `constellation`, avec les 309 mots et les 3 constellations.
4. Vérifier la connexion dans `backend/config.php` : hôte `localhost`, base `pendu`, utilisateur `root`, mot de passe vide (réglages par défaut de WAMP). À modifier sur un autre serveur.
5. Démarrer Apache et la base de données, puis ouvrir `http://localhost/projet_transversal_sn1/`.

## Pages

| Page | Accès | Rôle |
|---|---|---|
| `index.php` | public | Accueil, règles du jeu et barème des points |
| `register.php` | public | Inscription. Redirige vers `index.php` si déjà connecté |
| `login.php` | public | Connexion avec nom d'utilisateur et mot de passe. Redirige vers `index.php` si déjà connecté |
| `game.php` | public | Jeu. Les parties ne sont enregistrées que pour un joueur connecté |
| `leaderboard.php` | public | Classement des meilleurs joueurs |
| `profile.php` | connecté | Profil du joueur connecté. Redirige vers `login.php` sinon |
| `profile.php?username=NOM` | public | Profil du joueur `NOM`. Répond 404 si le joueur n'existe pas |
| `403.php`, `404.php` | - | Pages d'erreur personnalisées |

La déconnexion se fait avec le bouton **Logout** du menu : un formulaire POST traité par `backend/logout.php`, qui détruit la session.

## Règles du jeu

### Niveaux

Le joueur choisit une constellation, ce qui détermine le niveau. La difficulté est déduite du nombre d'étoiles : la constellation la plus fournie est la plus facile, la moins fournie est la plus difficile (`game_difficulty_for()` dans `backend/game.php`).

| Constellation | Étoiles (vies) | Niveau | Multiplicateur | Mots en base |
|---|---|---|---|---|
| `big-dipper` | 7 | easy | x1,0 | 101 |
| `cassiopeia` | 5 | medium | x1,5 | 105 |
| `crux` | 4 | hard | x3,0 | 103 |

Ajouter une constellation dans la table `constellation` la place automatiquement dans un niveau selon son nombre d'étoiles.

### Déroulement

- Un mot est tiré au hasard dans la liste du niveau (`ORDER BY RAND() LIMIT 1`).
- Le joueur propose des lettres de A à Z avec le clavier à l'écran.
- **Lettre correcte** : toutes ses occurrences sont révélées.
- **Lettre incorrecte** : une étoile s'éteint, soit 1 vie perdue.
- **Lettre déjà jouée** : le bouton est désactivé, aucune vie n'est perdue.
- **Victoire** : le mot est entièrement révélé avant l'extinction de la dernière étoile.
- **Défaite** : toutes les étoiles sont éteintes, et le mot est alors affiché.
- **Give up** abandonne la partie, qui n'est pas enregistrée.

### Score

Une victoire rapporte :

```
((vies restantes x 10) + (longueur du mot x 5)) x multiplicateur
```

Le résultat est arrondi à l'entier. Une défaite rapporte 0 point. Les constantes `GAME_POINTS_PER_LIFE` et `GAME_POINTS_PER_LETTER` de `backend/game.php` fixent les valeurs 10 et 5, et la même fonction `game_points()` sert à l'affichage des points possibles et à l'enregistrement.

### Enregistrement et classement

À la fin d'une partie, un joueur connecté voit sa partie enregistrée une seule fois dans `games` : joueur, mot, nombre de lettres jouées (`attempts`), victoire et points. Un visiteur non connecté peut jouer, mais rien n'est enregistré.

Le classement n'est stocké nulle part : il est recalculé à chaque affichage en additionnant les points de chaque joueur (`SUM(points)`). Les égalités partagent la même place. Il affiche les 20 premiers (`LEADERBOARD_LIMIT`), et la ligne du joueur connecté est ajoutée en bas s'il est hors du top.

## Architecture

Chaque page à la racine ne contient que du HTML et inclut un fichier de `backend/` qui porte sa logique (fonctions et traitement des formulaires). `header.php` est le menu commun à toutes les pages.

```
.
├── index.php, register.php, login.php, game.php, leaderboard.php, profile.php
├── header.php             menu commun, bouton de déconnexion
├── 403.php, 404.php       pages d'erreur
├── .htaccess              pages d'erreur personnalisées
├── backend/               logique PHP (accès direct interdit)
│   ├── config.php         session et connexion PDO ($dbh)
│   ├── register.php       inscription, validation CNIL
│   ├── login.php          connexion
│   ├── logout.php         déconnexion
│   ├── game.php           logique du jeu et score
│   ├── leaderboard.php    requête du classement
│   └── profile.php        statistiques et historique d'un joueur
├── css/                   une feuille de style par page
├── assets/                SVG des constellations
├── sql/pendu.sql          structure et données (accès direct interdit)
└── doc/projet final.pdf   cahier des charges
```

L'état d'une partie en cours est gardé dans `$_SESSION['game']` : le mot, les lettres jouées et le nombre d'erreurs. Le navigateur ne reçoit que l'affichage (lettres trouvées et `_`), jamais le mot tant que la partie continue.

Fonctions principales :

| Fichier | Fonctions |
|---|---|
| `backend/game.php` | `game_start`, `game_guess`, `game_status`, `game_save`, `game_points`, `game_view`, `game_constellation_cards`, `game_render_constellation` |
| `backend/leaderboard.php` | `leaderboard_fetch` |
| `backend/profile.php` | `profile_find_user`, `profile_stats`, `profile_recent_games` |
| `backend/register.php` | `passwd_strenght` (validation CNIL du mot de passe) |

## Base de données

Base `pendu`, moteur MyISAM, jeu de caractères `utf8mb4_unicode_ci`.

| Table | Colonnes |
|---|---|
| `users` | `id`, `username` (32, unique), `password_hash`, `email`, `created_at` |
| `words` | `id`, `word` (32, unique), `difficulty` (`easy`, `medium`, `hard`) |
| `games` | `id`, `user_id`, `word_id`, `attempts`, `victory` (0/1), `points`, `created_at` |
| `constellation` | `id`, `name`, `star_count`, `svg_path` |

`games.user_id` référence `users.id` et `games.word_id` référence `words.id`, avec un index sur chacune. MyISAM ne gère pas les clés étrangères : la cohérence est assurée par l'application.

Les mots sont en minuscules, uniquement de `a` à `z` (sans accent, trait d'union ni espace), car le jeu n'accepte que des lettres de A à Z.

## Sécurité

- **Injections SQL** : toutes les requêtes qui utilisent des données de l'utilisateur sont des requêtes préparées PDO, avec les exceptions activées.
- **Mots de passe** : stockés hachés avec `password_hash()` et vérifiés avec `password_verify()`.
- **Mot de passe CNIL** : au moins 12 caractères avec majuscule, minuscule, chiffre et caractère spécial, ou au moins 14 caractères avec 3 types de caractères sur 4, et 200 caractères au maximum. Les lettres accentuées comptent comme des lettres, pas comme des caractères spéciaux.
- **Validation des entrées** : email contrôlé par `filter_var(FILTER_VALIDATE_EMAIL)`, champs obligatoires, longueurs maximales, nom d'utilisateur unique, lettres jouées contrôlées par l'expression `/^[A-Z]$/`.
- **XSS** : toute donnée affichée passe par `htmlspecialchars(..., ENT_QUOTES, 'UTF-8')`.
- **Sessions** : `session_regenerate_id(true)` à la connexion et à l'inscription, et destruction complète de la session à la déconnexion. Le message d'erreur de connexion ne dit pas si c'est le nom ou le mot de passe qui est faux.
- **Accès aux fichiers** : `backend/` et `sql/` sont interdits d'accès direct par leur `.htaccess` (`Require all denied`). Le chemin des SVG est vérifié avec `realpath()` pour rester dans `assets/`.
- **Formulaires du jeu** : traités en POST puis redirigés vers `game.php`, ce qui évite le renvoi du formulaire à l'actualisation de la page.

## Équipe et Git

Projet réalisé par Antony BEHRENDT, Claude-Alex COROUGE et RAKOTOSON Harivony. 

Le projet est versionné sur Git. Les messages de commit suivent la forme `type: description`, par exemple `feat: added a leaderboard system` ou `fix: bug where newly registered account couldn't save matchs`.
