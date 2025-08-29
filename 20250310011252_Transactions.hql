-- 1) Création de la base de données et utilisation de celle-ci
CREATE DATABASE IF NOT EXISTS Transaction;
USE Transaction;

-- 2) Création de la table TransactionInfo avec les attributs indiqués
CREATE TABLE TransactionInfo (
    id STRING,
    chain INT,
    dept STRING,
    category STRING,
    entreprise STRING,
    brand STRING,
    `date` STRING,
    productsize STRING,
    productmeasure STRING,
    purchasequantity INT,
    purchaseamount DOUBLE
)
ROW FORMAT DELIMITED 
FIELDS TERMINATED BY ';' 
STORED AS TEXTFILE;

-- 3) Chargement des données depuis le fichier transactions.csv
LOAD DATA LOCAL INPATH 'C:/Users/jason/OneDrive/Desktop/transactions.csv' 
INTO TABLE TransactionInfo;

-- 4a) Requête : Montant total d’achat en dollars par catégorie
SELECT category, SUM(purchaseamount) AS total_purchase_amount 
FROM TransactionInfo 
GROUP BY category;

-- 4b) Requête : Montant total d’achat en dollars par client
SELECT id, SUM(purchaseamount) AS total_purchase_amount 
FROM TransactionInfo 
GROUP BY id;

-- 4c) Requête : Les 10 dates avec les meilleures ventes
SELECT `date`, SUM(purchaseamount) AS total_sales 
FROM TransactionInfo 
GROUP BY `date` 
ORDER BY total_sales DESC 
LIMIT 10;
