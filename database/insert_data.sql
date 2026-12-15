USE cooperative_livraison;

-- Réinitialisation dans l'ordre inverse des dépendances
DELETE FROM salaire_journalier;
DELETE FROM parametre_salaire;
DELETE FROM panne;
DELETE FROM tournee;
DELETE FROM distance_depot_zone;
DELETE FROM livreur;
DELETE FROM moto;
DELETE FROM zone;
DELETE FROM depot;

-- Dépôts
INSERT INTO depot (id, nom, adresse) VALUES
(1, 'Dépôt Analakely', 'Analakely, Antananarivo'),
(2, 'Dépôt Ivandry', 'Ivandry, Antananarivo');

-- Zones de livraison
INSERT INTO zone (id, nom) VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Antanimena'),
(4, 'Ankorondrano');

-- Motos
INSERT INTO moto (id, immatriculation, modele, date_mise_en_service) VALUES
(1, 'AA-101-BB', 'Honda CG 125', '2023-01-15'),
(2, 'AA-202-CC', 'Yamaha YBR 125', '2023-06-20'),
(3, 'AA-303-DD', 'TVS Apache 160', '2024-02-10'),
(4, 'AA-404-EE', 'Suzuki GN 125', '2022-11-05');

-- Livreurs
INSERT INTO livreur (id, nom, prenom, telephone, date_embauche) VALUES
(1, 'Rakoto', 'Jean', '0340000001', '2023-03-01'),
(2, 'Rabe', 'Paul', '0340000002', '2023-05-15'),
(3, 'Randria', 'Luc', '0340000003', '2024-01-10'),
(4, 'Rasoa', 'Marie', '0340000004', '2024-06-01');

-- Distances par couple (dépôt, zone)
INSERT INTO distance_depot_zone (depot_id, zone_id, distance_km) VALUES
(1, 1, 3.50),
(1, 2, 8.20),
(1, 3, 4.00),
(1, 4, 6.50),
(2, 1, 8.00),
(2, 2, 2.50),
(2, 3, 7.10),
(2, 4, 3.80);

-- Tournées sur octobre et novembre 2026
INSERT INTO tournee
(id, date_heure_debut, date_heure_fin, montant_recette, montant_carburant,
 moto_id, livreur_id, depot_id, zone_id) VALUES
-- 2026-10-01 : 3 tournées
(1,  '2026-10-01 07:00:00', '2026-10-01 11:30:00', 180000.00, 35000.00, 1, 1, 1, 1),
(2,  '2026-10-01 08:00:00', '2026-10-01 12:00:00', 150000.00, 30000.00, 2, 2, 1, 2),
(3,  '2026-10-01 13:00:00', '2026-10-01 17:30:00', 220000.00, 40000.00, 3, 3, 2, 4),

-- 2026-10-02 : le livreur 1 change de moto par rapport à la veille
(4,  '2026-10-02 07:30:00', '2026-10-02 12:00:00', 170000.00, 32000.00, 2, 1, 1, 3),
(5,  '2026-10-02 08:00:00', '2026-10-02 11:30:00', 140000.00, 25000.00, 1, 2, 2, 2),
(6,  '2026-10-02 13:00:00', '2026-10-02 18:00:00', 240000.00, 45000.00, 4, 4, 2, 1),

-- 2026-10-15 : plusieurs tournées
(7,  '2026-10-15 07:00:00', '2026-10-15 12:00:00', 200000.00, 38000.00, 1, 3, 1, 4),
(8,  '2026-10-15 08:30:00', '2026-10-15 13:00:00', 160000.00, 30000.00, 2, 2, 2, 3),
(9,  '2026-10-15 14:00:00', '2026-10-15 18:00:00', 190000.00, 36000.00, 3, 1, 1, 1),

-- 2026-10-20
(10, '2026-10-20 07:00:00', '2026-10-20 11:00:00', 130000.00, 22000.00, 4, 4, 1, 3),
(11, '2026-10-20 12:30:00', '2026-10-20 17:00:00', 210000.00, 39000.00, 1, 2, 2, 4),

-- 2026-10-30 : moto 3 en panne à partir du 2026-10-28, non utilisée
(12, '2026-10-30 08:00:00', '2026-10-30 12:30:00', 175000.00, 33000.00, 2, 1, 1, 1),
(13, '2026-10-30 13:30:00', '2026-10-30 18:00:00', 230000.00, 42000.00, 4, 3, 2, 2),

-- 2026-11-01 : moto 3 toujours en panne
(14, '2026-11-01 07:00:00', '2026-11-01 11:30:00', 185000.00, 34000.00, 1, 1, 1, 2),
(15, '2026-11-01 08:00:00', '2026-11-01 12:00:00', 155000.00, 29000.00, 2, 2, 2, 4),
(16, '2026-11-01 13:00:00', '2026-11-01 17:30:00', 205000.00, 37000.00, 4, 4, 1, 4),

-- 2026-11-02 : moto 3 toujours en panne
(17, '2026-11-02 07:30:00', '2026-11-02 12:00:00', 165000.00, 31000.00, 1, 3, 2, 3),
(18, '2026-11-02 08:00:00', '2026-11-02 11:30:00', 145000.00, 26000.00, 4, 1, 1, 1),
(19, '2026-11-02 13:00:00', '2026-11-02 18:00:00', 250000.00, 46000.00, 2, 2, 1, 4),

-- 2026-11-15 : moto 3 est de nouveau disponible
(20, '2026-11-15 07:00:00', '2026-11-15 11:30:00', 195000.00, 35000.00, 3, 3, 1, 3),
(21, '2026-11-15 08:00:00', '2026-11-15 12:30:00', 180000.00, 34000.00, 1, 4, 2, 2),
(22, '2026-11-15 13:00:00', '2026-11-15 17:30:00', 220000.00, 41000.00, 4, 1, 1, 2),

-- 2026-11-16 : plusieurs tournées
(23, '2026-11-16 07:30:00', '2026-11-16 12:00:00', 170000.00, 32000.00, 2, 3, 2, 1),
(24, '2026-11-16 08:00:00', '2026-11-16 12:00:00', 150000.00, 28000.00, 3, 4, 2, 3),
(25, '2026-11-16 13:00:00', '2026-11-16 18:00:00', 260000.00, 48000.00, 1, 2, 1, 1);

-- Pannes
-- Panne de la moto 3 à cheval sur octobre et novembre
INSERT INTO panne (id, moto_id, date_debut, date_fin, description) VALUES
(1, 3, '2026-10-28 08:00:00', '2026-11-04 18:00:00', 'Panne moteur, réparation en atelier'),
(2, 2, '2026-11-10 09:00:00', '2026-11-12 17:00:00', 'Problème de freins'),
(3, 4, '2026-10-25 08:00:00', '2026-10-26 18:00:00', 'Crevaison et entretien');

-- Paramètres de salaire initiaux : un par moto
INSERT INTO parametre_salaire
(moto_id, versement_min, pourcentage_superieur, pourcentage_inferieur, date_application) VALUES
(1, 120000.00, 25.00, 8.00, '2026-10-01'),
(2, 130000.00, 25.00, 8.00, '2026-10-01'),
(3, 110000.00, 25.00, 8.00, '2026-10-01'),
(4, 100000.00, 25.00, 8.00, '2026-10-01');