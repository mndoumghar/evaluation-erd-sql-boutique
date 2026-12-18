-- 1. Lister tous les clients.

SELECT * FROM clients;


-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT * FROM commandes WHERE montant_total <= 100 ;


-- 3. Lister les clients qui ont une carte de fidélité.
  SELECT c.nom , c.prenom FROM clients c INNER JOIN cartes_fidelite cf on c.id = cf.id_client;


-- 4. Compter les commandes de chaque client, y compris les clients sans commande.

SELECT  prenom , COUNT(c.id) FROM clients c 
    INNER JOIN  commandes cm 
    on c.id = cm.id_client 
    GROUP BY prenom ;

    -- 5. Calculer le montant total des commandes.
    SELECT SUM(montant_total) FROM commandes;

    
-- 6. Trouver le montant de la commande la plus chère.
  SELECT MAX(montant_total) FROM commandes;



-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
SELECT  prenom , COUNT(c.id) FROM clients c 
INNER JOIN  commandes cm 
on c.id = cm.id_client 
GROUP BY prenom
having COUNT(c.id) <=2
ORDER BY COUNT(c.id);


-- 8a. Insérer une commande de 120 MAD pour un client existant.

UPDATE  commandes 
SET montant_total = 120
WHERE id = 1;
SELECT * FROM commandes;



-- 8b. Modifier le montant de cette commande à 150 MAD.

UPDATE  commandes 
SET montant_total = 150
WHERE id = 1;
SELECT * FROM commandes;

-- 8c. Supprimer cette même commande.
DELETE FROM commandes WHERE id = 1;

SELECT * FROM commandes;
