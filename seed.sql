

insert INTO clients( nom, e_mail, prenom,created_at) VALUES 
('ndoumghar', 'user1@gmail.com', 'mohamed', '2026-02-04'),
 ('ali', 'user2@gmail.com', 'ali', '2026-03-04'),
('mod', 'user3@gmail.com', 'motapha', '2026-05-04'),
('ahmed', 'user4@gmail.com', 'ahmed', '2026-06-04');
      



insert INTO cartes_fidelite(nemroCart, id_client,created_at) VALUES ("ZH12546", 2,'2026-02-04'),
("FH453", 2, '2026-02-04'),
("TH454", 3, '2026-02-04'),
("DH5456", 1, '2026-02-04');



insert INTO commandes(montant_total, id_client, created_at) VALUES 
(50, 2, '2026-02-04'),
(54, 2, '2026-02-04'),
(100, 3, '2026-02-04'),
(5454, 1, '2026-02-04'),
(120, 1, '2026-02-04'),
(3563, 1, '2026-02-04');
