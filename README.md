# TomTroc

Site de mise en relation entre lecteurs pour l'échange de livres.
Développé en PHP (architecture MVC, POO), sans librairie tierce.

## Stack technique

- PHP 8.2.12
- MySQL
- HTML / CSS / JS

## Installation

1. Cloner le dépôt.
2. Créer la base en exécutant `database/schema.sql`.
3. Charger le jeu de démonstration avec `database/fixtures.sql`.
4. Dupliquer `config/config.example.php` en `config/config.php` et y renseigner les identifiants de connexion à la base.
5. Faire pointer la racine du serveur web sur le dossier `public/`.

## Comptes de démonstration

Après exécution de `database/fixtures.sql`, quatre comptes sont disponibles.
Mot de passe commun : `Password123!`

|Identifiant | Rôle dans la démonstration |
| --- | --- |
| `demo@tomtroc.fr` | Compte principal - bibliothèque fournie et conversation en cours |
| `alice@tomtroc.fr` | Interlocutrice du compte de démonstration |
| `bastien@tomtroc.fr` | Possède un livre sans image |
| `chloe@tomtroc.fr` | Possède deux livres, dont un indisponible |
