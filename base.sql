CREATE DATABASE hopital;

\c hopital;
CREATE TABLE patient (
    id_patient INT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    age VARCHAR(100),
    telephone VARCHAR(15)
);
