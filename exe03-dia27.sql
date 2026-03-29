CREATE DATABASE db_cidade_dos_vegetais;

USE db_cidade_dos_vegetais;

CREATE TABLE tb_categorias(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nomecategoria VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
datavalidade DATE NOT NULL,
precokg DECIMAL(5,2) NOT NULL,
produtor VARCHAR(255) NOT NULL,
categoriaid BIGINT
);

SELECT * FROM tb_produtos;
SELECT * FROM tb_categorias;

ALTER TABLE tb_produtos ADD CONSTRAINT fk_produtos_categorias 
FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id); 

INSERT INTO tb_categorias(nomecategoria) VALUES ("Frutas");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Legumes");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Verduras");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Temperos");
INSERT INTO tb_categorias(nomecategoria) VALUES ("Raízes/Tubérculos");

INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Maçã","2026-04-7",7.99,"Fazenda Santa Maria",1);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Uva","2026-04-5",9.99,"Fazenda Araújo",1);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Cenoura","2026-04-10",5.99,"Horta Eduardo",2);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Abobrinha","2026-04-7",6.99,"Fazenda Bela Vista",2);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Rúcula","2026-04-3",4.99,"Horta Folha Viva",3);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Alface Americana","2026-04-2",3.99,"Horta Folha Viva",3);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Páprica","2026-06-20",24.50,"Fazenda Araújo",4);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Noz-moscada", "2026-12-10", 120.00, "Rose Especiarias",4);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Cardamomo", "2026-12-15", 299.00, "Rose Especiarias",4);
INSERT INTO tb_produtos(nome, datavalidade, precokg, produtor, categoriaid) VALUES ("Batata inglesa", "2026-04-20", 6.99, "Fazenda Bela Vista",5);

SELECT * FROM tb_produtos WHERE precokg > 50;

SELECT * FROM tb_produtos WHERE precokg BETWEEN 50 AND 150;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";

SELECT nome, datavalidade, precokg, produtor, tb_categorias.nomecategoria FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id;

SELECT nome, datavalidade, precokg, produtor, tb_categorias.nomecategoria FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id WHERE categoriaid = 1;
