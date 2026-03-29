CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
    quantidade INT,
    datavalidade DATE,
	preco DECIMAL(7,2) NOT NULL,
    marca VARCHAR(255) 
);

SELECT * FROM tb_produtos;

INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca) VALUES ("La Vie Est Belle",50,"2031-1-15",519.00,"Lancôme");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca) VALUES ("212 Vip Rosé",85,"2030-12-20",709.00,"Carolina Herrera");

ALTER TABLE tb_produtos ADD variacao VARCHAR(255);

UPDATE tb_produtos SET variacao = "125 ml" WHERE id = 2;
UPDATE tb_produtos SET variacao = "30 ml" WHERE id = 1;

INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Idôle",44,"2031-1-15",1049.00,"Lancôme", "100 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Miss Dior",35,"2030-11-10",929.00,"Dior", "50 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Chanel N5",20,"2030-9-9",1290.00,"Chanel", "100 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Prada Paradoxe",38,"2031-10-2",989.00,"Prada", "50 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("J'adore",21,"2031-1-2",909.00,"Dior", "50 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Coco Mademoiselle",18,"2031-2-22",1290.00,"Chanel", "100 ml");
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco, marca, variacao) VALUES ("Goddess",8,"2031-3-11",189.00,"Burberry", "10 ml");

SELECT * FROM tb_produtos WHERE preco > 500.00;
SELECT * FROM tb_produtos WHERE preco < 500.00;

UPDATE tb_produtos SET preco = 499.00 WHERE id = 1;

