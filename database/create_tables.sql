CREATE DATABASE IF NOT EXISTS cooperative_livraison;

USE cooperative_livraison;

DROP TABLE IF EXISTS salaire_journalier;
DROP TABLE IF EXISTS parametre_salaire;
DROP TABLE IF EXISTS panne;
DROP TABLE IF EXISTS tournee;
DROP TABLE IF EXISTS distance_depot_zone;
DROP TABLE IF EXISTS livreur;
DROP TABLE IF EXISTS moto;
DROP TABLE IF EXISTS zone;
DROP TABLE IF EXISTS depot;

-- Dépôts de départ
CREATE TABLE depot (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  adresse VARCHAR(255)
);

-- Zones de livraison
CREATE TABLE zone (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
);

-- Motos de la coopérative
CREATE TABLE moto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  immatriculation VARCHAR(50) NOT NULL,
  modele VARCHAR(100),
  date_mise_en_service DATE
);

-- Livreurs
CREATE TABLE livreur (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  telephone VARCHAR(30),
  date_embauche DATE
);

-- Distance connue pour un couple (dépôt de départ, zone de livraison)
CREATE TABLE distance_depot_zone (
  depot_id INT NOT NULL,
  zone_id INT NOT NULL,
  distance_km DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (depot_id, zone_id),
  CONSTRAINT fk_distance_depot
    FOREIGN KEY (depot_id) REFERENCES depot(id),
  CONSTRAINT fk_distance_zone
    FOREIGN KEY (zone_id) REFERENCES zone(id)
);

-- Tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone
CREATE TABLE tournee (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_heure_debut DATETIME NOT NULL,
  date_heure_fin DATETIME NOT NULL,
  montant_recette DECIMAL(12,2) NOT NULL,
  montant_carburant DECIMAL(12,2) NOT NULL,
  moto_id INT NOT NULL,
  livreur_id INT NOT NULL,
  depot_id INT NOT NULL,
  zone_id INT NOT NULL,
  CONSTRAINT fk_tournee_moto
    FOREIGN KEY (moto_id) REFERENCES moto(id),
  CONSTRAINT fk_tournee_livreur
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
  CONSTRAINT fk_tournee_depot
    FOREIGN KEY (depot_id) REFERENCES depot(id),
  CONSTRAINT fk_tournee_zone
    FOREIGN KEY (zone_id) REFERENCES zone(id)
);

-- Périodes de panne d'une moto
-- date_fin NULL signifie : panne encore en cours
CREATE TABLE panne (
  id INT AUTO_INCREMENT PRIMARY KEY,
  moto_id INT NOT NULL,
  date_debut DATETIME NOT NULL,
  date_fin DATETIME NULL,
  description VARCHAR(255),
  CONSTRAINT fk_panne_moto
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

-- Paramètres de salaire historisés par moto
-- Chaque modification insère une nouvelle ligne avec une date d'application
CREATE TABLE parametre_salaire (
  id INT AUTO_INCREMENT PRIMARY KEY,
  moto_id INT NOT NULL,
  versement_min DECIMAL(12,2) NOT NULL,
  pourcentage_superieur DECIMAL(5,2) NOT NULL,
  pourcentage_inferieur DECIMAL(5,2) NOT NULL,
  date_application DATE NOT NULL,
  CONSTRAINT fk_param_salaire_moto
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE salaire_journalier (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_salaire DATE NOT NULL,
  livreur_id INT NOT NULL,
  moto_id INT NOT NULL,
  versement DECIMAL(12,2) NOT NULL,
  versement_min_applique DECIMAL(12,2) NOT NULL,
  pourcentage_applique DECIMAL(5,2) NOT NULL,
  montant_salaire DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_salaire_livreur
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
  CONSTRAINT fk_salaire_moto
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);