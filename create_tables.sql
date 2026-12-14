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
