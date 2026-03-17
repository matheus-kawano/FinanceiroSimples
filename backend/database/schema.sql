CREATE DATABASE IF NOT EXISTS financas;
USE financas;

CREATE TABLE usuarios (
    usucod INT AUTO_INCREMENT PRIMARY KEY,
    usunom VARCHAR(100) NOT NULL,
    usuema VARCHAR(150) NOT NULL UNIQUE,
    ususen VARCHAR(255) NOT NULL,
    usudatinc TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categorias (
    catcod INT AUTO_INCREMENT PRIMARY KEY,
    catnom VARCHAR(100) NOT NULL,
    cattip ENUM('R', 'D') NOT NULL, -- R = Receita, D = Despesa
    catdatinc TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE contas (
    concod INT AUTO_INCREMENT PRIMARY KEY,
    connom VARCHAR(100) NOT NULL, -- Ex: Carteira, Banco, Nubank
    consalini DECIMAL(10,2) DEFAULT 0,
    usucod INT NOT NULL,
    condatinc TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usucod) REFERENCES usuarios(usucod)
);

CREATE TABLE transacoes (
    tracod INT AUTO_INCREMENT PRIMARY KEY,
    tradesc TEXT NOT NULL,
    traval DECIMAL(10,2) NOT NULL,
    tratip ENUM('R', 'D') NOT NULL,
    tradat DATE DEFAULT CURRENT_DATE,
    usucod INT NOT NULL,
    catcod INT NOT NULL,
    concod INT,
    tradatinc TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usucod) REFERENCES usuarios(usucod),
    FOREIGN KEY (catcod) REFERENCES categorias(catcod),
    FOREIGN KEY (concod) REFERENCES contas(concod)
);
