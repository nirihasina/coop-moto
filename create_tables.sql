PRAGMA foreign_keys = ON;

CREATE TABLE depot   (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);
CREATE TABLE zone    (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);
CREATE TABLE moto    (id INTEGER PRIMARY KEY, immatriculation TEXT NOT NULL UNIQUE);
CREATE TABLE livreur (id INTEGER PRIMARY KEY, nom TEXT NOT NULL);

CREATE TABLE distance (
    depot_id INTEGER NOT NULL REFERENCES depot(id),
    zone_id  INTEGER NOT NULL REFERENCES zone(id),
    km REAL NOT NULL,
    PRIMARY KEY (depot_id, zone_id)
);

CREATE TABLE tournee (
    id INTEGER PRIMARY KEY,
    moto_id    INTEGER NOT NULL REFERENCES moto(id),
    livreur_id INTEGER NOT NULL REFERENCES livreur(id),
    depot_id   INTEGER NOT NULL,
    zone_id    INTEGER NOT NULL,
    debut TEXT NOT NULL,
    fin   TEXT NOT NULL,
    recette   REAL NOT NULL,
    carburant REAL NOT NULL,
    CHECK (fin > debut),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distance(depot_id, zone_id)
);

CREATE TABLE panne (
    id INTEGER PRIMARY KEY,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    date_debut TEXT NOT NULL,
    date_fin   TEXT
);

CREATE TABLE versement_minimum (
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    date_application TEXT NOT NULL,
    montant REAL NOT NULL,
    PRIMARY KEY (moto_id, date_application)
);

CREATE TABLE parametre_salaire (
    date_application TEXT PRIMARY KEY,
    pct_atteint     REAL NOT NULL,
    pct_non_atteint REAL NOT NULL
);