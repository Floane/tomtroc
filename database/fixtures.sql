-- Jeu de données de démonstration --

USE tomtroc;

-- Remise à zéro des tables --
DELETE FROM message;
DELETE FROM conversation;
DELETE FROM book;
DELETE FROM user;

ALTER TABLE message AUTO_INCREMENT = 1;
ALTER TABLE conversation AUTO_INCREMENT = 1;
ALTER TABLE book AUTO_INCREMENT = 1;
ALTER TABLE user AUTO_INCREMENT = 1;

-- Membres --
INSERT INTO user (id, username, email, password, avatar, created_at) VALUES
(1, 'alice', 'alice@tomtroc.fr', '$2y$10$69H.4AnRHXo.pbyqUm3DxON4Drjl7FbEy23QEfAyLXbxD2MYrsZOW', 'demo-avatar-alice.jpg', '2024-06-01 10:00:00'),
(2, 'bastien', 'bastien@tomtroc.fr', '$2y$10$Y/njOGJzSL57Jk9/9EPs.uyQeEeq3DSFpaZrHpxTP8zN203/IQEYy', NULL, '2026-10-02 18:45:00'),
(3, 'chloe', 'chloe@tomtroc.fr', '$2y$10$yPWDB4s9QF4GUVkQz7aSeOrup1EzNe69pGzl7PuOcqPIHJ5lqpxBq', 'demo-avatar-chloe.jpg', '2026-10-21 09:03:00'),
(4, 'demo', 'demo@tomtroc.fr', '$2y$10$JeZ50NAAg8fFliiF4Q2N6exuRGeMYiXa9LPSAIWJXZeSe2f9TZety', NULL, '2026-11-05 14:30:00');

-- Livres --
INSERT INTO book (user_id, title, author, image, description, is_available, created_at) VALUES
(1, 'Le Comte de Monte-Cristo', 'Alexandre Dumas', 'demo-livre-1.jpg', 'Exemplaire de poche un peu jauni mais complet. Je le prête volontiers, il mérite d''être lu au moins une fois.', TRUE, '2026-09-15 11:00:00'),
(1, 'Les Misérables', 'Victor Hugo', 'demo-livre-2.jpg', 'Édition intégrale en un volume. Lourd à transporter, parfait pour un hiver entier.', TRUE, '2026-09-18 16:20:00'),
(1, 'L''Étranger', 'Albert Camus', 'demo-livre-3.jpg', 'Petit format, annotations au crayon de ma période lycée. Actuellement prêté à une amie.', FALSE, '2026-09-20 08:45:00'),
(2, 'Madame Bovary', 'Gustave Flaubert', 'demo-livre-4.jpg', 'Très bon état, jamais ouvert depuis que je l''ai racheté d''occasion.', TRUE, '2026-10-03 10:05:00'),
(2, 'Le Petit Prince', 'Antoine de Saint-Exupéry', 'demo-livre-5.jpg', 'Avec les illustrations originales. Idéal à faire circuler.', TRUE, '2026-10-05 19:30:00'),
(2, 'Germinal', 'Émile Zola', NULL, 'Couverture abîmée, pages intactes. Je n''ai pas de photo correcte à publier pour l''instant.', TRUE, '2026-10-08 12:15:00'),
(3, 'Voyage au bout de la nuit','Louis-Ferdinand Céline', 'demo-livre-6.jpg', 'Exemplaire dense, à réserver aux longues soirées. Échange contre n''importe quel roman du XIXe.', TRUE, '2026-10-22 14:00:00'),
(3, 'La Peste', 'Albert Camus', 'demo-livre-7.jpg', 'Relu trois fois, la tranche s''en ressent. En cours de lecture par quelqu''un d''autre.', FALSE, '2026-10-24 09:40:00'),
(3, 'Bel-Ami', 'Guy de Maupassant', 'demo-livre-8.jpg', 'Édition scolaire avec dossier pédagogique à la fin, pratique si vous le lisez pour les cours.', TRUE, '2026-10-28 17:55:00'),
(4, 'Le Rouge et le Noir', 'Stendhal', 'demo-livre-9.jpg', 'Grand format, très agréable à manipuler. Disponible immédiatement.', TRUE, '2026-11-06 08:20:00'),
(4, 'Candide', 'Voltaire', NULL, 'Format poche, parfait pour un trajet de train. Photo à venir.', TRUE, '2026-11-07 13:10:00'),
(4, 'Notre-Dame de Paris', 'Victor Hugo', 'demo-livre-10.jpg', 'Belle édition reliée héritée de mes grands-parents. Je la prête avec un peu d''appréhension.',TRUE, '2026-11-09 20:00:00');

-- Conversations --
INSERT INTO conversation (id, user_one_id, user_two_id, created_at) VALUES
(1, 1, 2, '2026-11-10 09:00:00'),
(2, 2, 3, '2026-11-18 15:30:00'),
(3, 1, 4, '2026-11-25 11:45:00');

-- Messages --
INSERT INTO message (conversation_id, sender_id, content, created_at) VALUES
(1, 1, 'Bonjour Bastien, ton exemplaire de Madame Bovary est toujours disponible ?', '2026-11-10 09:00:00'),
(1, 2, 'Bonjour ! Oui, toujours. Tu avais quelque chose à proposer en échange ?', '2026-11-10 10:12:00'),
(1, 1, 'Le Comte de Monte-Cristo, si ça te tente. Il est en bon état.', '2026-11-10 10:30:00'),
(1, 2, 'Parfait. On se cale ça cette semaine ?', '2026-11-10 18:05:00'),

(2, 3, 'Salut, je cherche Germinal depuis un moment. Tu accepterais un échange ?', '2026-11-18 15:30:00'),
(2, 2, 'Avec plaisir. Qu''est-ce que tu as dans ta bibliothèque ?', '2026-11-19 08:45:00'),
(2, 3, 'Bel-Ami, dans une édition scolaire avec le dossier à la fin.', '2026-11-19 09:02:00'),

(3, 4, 'Bonjour Alice, Les Misérables en un seul volume, c''est bien l''intégrale ?', '2026-11-25 11:45:00'),
(3, 1, 'Oui, tout y est. C''est un pavé, je préviens.', '2026-11-25 12:20:00'),
(3, 4, 'Ça me va. Je te propose Le Rouge et le Noir en échange.', '2026-11-25 12:35:00');
