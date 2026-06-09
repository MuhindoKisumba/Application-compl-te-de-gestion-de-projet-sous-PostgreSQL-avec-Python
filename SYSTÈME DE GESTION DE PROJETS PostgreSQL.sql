/******************************************************************
                SYSTÈME DE GESTION DE PROJETS
                    PostgreSQL
******************************************************************/

/*===============================================================
  CRÉATION DE LA TABLE UTILISATEURS
===============================================================*/
CREATE TABLE utilisateurs (
    -- Identifiant unique de l'utilisateur
    id_utilisateur SERIAL PRIMARY KEY,

    -- Informations personnelles
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),

    -- Adresse email unique
    email VARCHAR(150) UNIQUE NOT NULL,

    -- Mot de passe (à stocker hashé)
    mot_de_passe TEXT NOT NULL,

    -- Rôle de l'utilisateur
    role VARCHAR(50) DEFAULT 'membre',

    -- Date de création automatique
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/*===============================================================
  CRÉATION DE LA TABLE PROJETS
===============================================================*/
CREATE TABLE projets (

    -- Identifiant du projet
    id_projet SERIAL PRIMARY KEY,

    -- Nom du projet
    nom_projet VARCHAR(200) NOT NULL,

    -- Description détaillée
    description TEXT,

    -- Dates du projet
    date_debut DATE,
    date_fin DATE,

    -- Budget alloué
    budget NUMERIC(15,2),

    -- État du projet
    statut VARCHAR(50) DEFAULT 'Planification',

    -- Responsable du projet
    responsable INTEGER REFERENCES utilisateurs(id_utilisateur),

    -- Date d'enregistrement
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);