-- Regle de gestion liste --
    - Un livreur peut  changer de moto d un jour a l autre , pas en cours de tournee
    - Une tournee :
        - ALLER : depart d un depot A vers zone de livraison B 
        - RETOUR : retour au depot depuis la zone de livraison, B vers A

--MCD--

--MCL--

CREATE DATABASE livraison;

CREATE TABLE motos(
    id_moto INT PRIMARY KEY AUTO_INCREMENT,
    model VARCHAR(50)
);

 CREATE TABLE livreurs(
    id_livreur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(50)
 );

 CREATE TABLE depot(
    id_depot INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50)
 );

 CREATE TABLE zone_livraison(
    id_zone INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50)
 );

 CREATE TABLE distance (
    id_distance INT PRIMARY KEY AUTO_INCREMENT,
    id_depot    INT NOT NULL REFERENCES depot(id_depot),
    id_zone     INT NOT NULL REFERENCES zone_livraison(id_zone),
    distance_km DECIMAL(10, 2) NOT NULL
);


CREATE TABLE affectation_journaliere (
    id_affectation INT PRIMARY KEY AUTO_INCREMENT,
    date_jour DATE NOT NULL, 
    id_moto INT NOT NULL REFERENCES moto(id_moto),
    id_livreur INT NOT NULL REFERENCES livreur(id_livreur)
);

CREATE TABLE tournee (
    id_tournee INT PRIMARY KEY AUTO_INCREMENT,
    id_affectation INT NOT NULL REFERENCES affectation_journaliere(id_affectation),
    id_distance INT NOT NULL REFERENCES distance(id_distance),
    date_heure_debut DATE NOT NULL, 
    date_heure_fin date NOT NULL,  
    montant_recette REAL NOT NULL CHECK (montant_recette >= 0),
    montant_carburant REAL NOT NULL CHECK (montant_carburant >= 0),
    CHECK (date_heure_fin >= date_heure_debut)
);

CREATE TABLE panne_moto (
    id_panne INT PRIMARY KEY AUTO_INCREMENT,
    id_moto INT NOT NULL REFERENCES moto(id_moto),
    date_debut DATE NOT NULL,
    date_fin DATE,
    description TEXT,
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE parametre_salaire (
    id_parametre INT PRIMARY KEY AUTO_INCREMENT,
    date_debut_effet DATE NOT NULL,
    taux_inferieur REAL NOT NULL CHECK (taux_inferieur >= 0 AND taux_inferieur <= 1),
    taux_superieur REAL NOT NULL CHECK (taux_superieur >= 0 AND taux_superieur <= 1)
);


CREATE TABLE salaire_journalier (
    id_salaire INT PRIMARY KEY AUTO_INCREMENT,
    date_jour TEXT NOT NULL,
    id_livreur INT NOT NULL REFERENCES livreur(id_livreur),
    id_moto INT NOT NULL REFERENCES moto(id_moto),
    id_parametre INT NOT NULL REFERENCES parametre_salaire(id_parametre),
    total_recette REAL NOT NULL,
    versement_minimum_applique REAL NOT NULL,
    taux_applique REAL NOT NULL,
    montant_salaire REAL NOT NULL,
    UNIQUE (date_jour, id_livreur)
);


