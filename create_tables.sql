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

 