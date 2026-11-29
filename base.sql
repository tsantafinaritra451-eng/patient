-- Active: 1792699833195@@127.0.0.1@5432@hopital
CREATE DATABASE hopital;

\c hopital;
CREATE TABLE patient (
    id_patient INT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    age VARCHAR(100),
    telephone VARCHAR(15)
);

DELETE FROM patient WHERE id_patient = 0;


SELECT current_user, session_user, current_database();