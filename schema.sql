CREATE TABLE clients (
  id INT primary key AUTO_INCREMENT,
  nom varchar(20) NOT NULL,
  e_mail VARCHAR(40) unique NOT NULL,
  prenom varchar(20) NOT NULL,
  created_at DATE
);



CREATE TABLE cartes_fidelite (
  id INTEGER primary key AUTO_INCREMENT,
  nemroCart varchar(20) NOT NULL,
  created_at DATE ,
  id_client INTEGER,
  CONSTRAINT fk_fidelite_id_client FOREIGN KEY ( id_client) REFERENCES clients(id)
);


CREATE TABLE commandes (
    id integer primary key  AUTO_INCREMENT,
    created_at DATE ,
    montant_total integer NOT NULL DEFAULT 0,
    id_client INTEGER,
    CONSTRAINT fk_commandes_id_client FOREIGN KEY ( id_client) REFERENCES clients(id)
);
