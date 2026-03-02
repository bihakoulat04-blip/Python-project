create database project;
use project;
-- Fichier: database/schema.sql

-- Table pour les Produits
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY, -- PRIMARY KEY: l'identifiant unique
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,     -- DECIMAL pour les prix (ex: 19.99)
    quantity_in_stock INT NOT NULL
);

-- Table pour les Clients
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL -- UNIQUE: deux clients ne peuvent pas avoir le même email
);

-- Table pour les Commandes
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) -- FOREIGN KEY: relie la commande au client
);

-- Table pour les Lignes de Commande (le lien entre une commande et les produits)
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);