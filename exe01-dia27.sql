CREATE DATABASE db_pizzaria_legal; 

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL
);

CREATE TABLE tb_pizzas(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
sabor VARCHAR(255) NOT NULL,
tamanho VARCHAR(255) NOT NULL,
saborborda VARCHAR(255) NOT NULL,
preco DECIMAL(4,2) NOT NULL,
categoriaid BIGINT
);

SELECT * FROM tb_pizzas;
SELECT * FROM tb_categorias;

ALTER TABLE tb_pizzas ADD CONSTRAINT fk_pizzas_categorias 
FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id); 

INSERT INTO tb_categorias(nome) VALUES ("Pizza Salgada");
INSERT INTO tb_categorias(nome) VALUES ("Pizza Doce");
INSERT INTO tb_categorias(nome) VALUES ("Esfirra Salgada");
INSERT INTO tb_categorias(nome) VALUES ("Esfirra Doce");
INSERT INTO tb_categorias(nome) VALUES ("Fogazza Salgada");
INSERT INTO tb_categorias(nome) VALUES ("Fogazza Doce");

INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Mussarela","Grande","Catupiry", 40.00,1);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Calabresa","Grande","Cheddar", 40.00,1);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Frango com Catupiry","Brotinho","Sem sabor", 42.00,1);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Marguerita","Brotinho","Sem sabor", 30.00,1);

UPDATE tb_pizzas SET preco = 32.00 WHERE id = 3;

INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Romeu e Julieta","Brotinho","Chocolate", 35.00,2);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Brigadeiro","Grande","Leite Ninho", 50.00,2);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Portuguesa","Brotinho","Catupiry", 32.00,1);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Meia Mussarela - Meia Calabresa","Grande","Sem sabor", 42.00,1);
INSERT INTO tb_pizzas(sabor, tamanho, saborborda, preco, categoriaid) VALUES ("Frango com Catupiry","Gigante","Catupiry", 65.00,1);

SELECT * FROM tb_pizzas WHERE preco > 45;
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50 AND 100;

SELECT * FROM tb_pizzas WHERE sabor LIKE "%M%"; -- OBS: PEDIA NOME, MAS NA MINHA CHAMEI DE SABOR!

SELECT sabor, tamanho, saborborda, preco, tb_categorias.nome FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoriaid = tb_categorias.id;

SELECT sabor, tamanho, saborborda, preco, tb_categorias.nome FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoriaid = tb_categorias.id WHERE categoriaid = 2;

