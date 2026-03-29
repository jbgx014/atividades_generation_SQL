CREATE DATABASE db_farmacia_bem_estar; 

USE db_farmacia_bem_estar; 

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nomecategoria VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
marca VARCHAR(255) NOT NULL,
datavalidade DATE,
preco DECIMAL(6,2) NOT NULL,
categoriaid BIGINT
);

SELECT * FROM tb_produtos;
SELECT * FROM tb_categorias;

ALTER TABLE tb_produtos ADD CONSTRAINT fk_produtos_categorias 
FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id); 

INSERT INTO tb_categorias(nomecategoria) VALUES ("Medicamentos");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Beleza");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Cabelos");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Higiene Pessoal");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Mamãe e Bebê");

INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Mounjaro Tirzepatida","Eli Lilly","2028-03-20",1699.00,1);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Dipirona Monoidratada","Neo Química","2026-09-10",4.99,1);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Óleo Demaquilante","Bioré","2027-12-12",50.99,2);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Óleo Extraordinário Elseve L'Oréal Paris","Elseve","2028-6-2",32.99,3);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Kit Sabonete em Barra Dove - 6 unidades","Dove","2027-12-7",23.90,4);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Fralda Huggies Máxima Proteção XXG 80 Unidades","Huggies","2030-12-1",105.90,5);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Vitamina C Cenevit Zinco Efervescente 1g","Legrand","2028-10-7",20.90,1);
INSERT INTO tb_produtos(nome, marca, datavalidade, preco, categoriaid) VALUES ("Analgésico e Antitérmico Vick Pyrena 500mg/5g 5g Camomila","Vick","2028-6-5",5.10,1);

SELECT * FROM tb_produtos WHERE preco > 50;
SELECT * FROM tb_produtos WHERE preco BETWEEN 5 AND 60;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";

SELECT nome, marca, datavalidade, preco, tb_categorias.nomecategoria FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id;

SELECT nome, marca, datavalidade, preco, tb_categorias.nomecategoria FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id WHERE categoriaid = 1;
