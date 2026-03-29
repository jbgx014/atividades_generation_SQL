CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_estudantes(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
    serie VARCHAR(255) NOT NULL, 
    dataNascimento DATE NOT NULL,
    telefone VARCHAR(255) NOT NULL,
    endereco VARCHAR(255) NOT NULL
);

SELECT * FROM tb_estudantes;

INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco) VALUES ("Helena","6ª série","2015-3-15","11991516232","Rua das Rosas, 45 - CEP 03256-000");
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco) VALUES ("Samira","4ª série","2013-1-11","11974589636","Rua Avelino Barbosa, 108 - CEP 03357-000");
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco) VALUES ("Alex","8ª série","2013-12-12","11965238615","Rua Lourenço Souza, 15 - CEP 03358-100");
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco) VALUES ("Janaina","3ª série","2018-4-22","11945963625","Av. Justino Gonçalves, 1890, ap 104 - CEP 03359-100");
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco) VALUES ("Wander","5ª série","2016-5-2","11968932791","Av. Justino Gonçalves, 1004 - CEP 03359-100");

ALTER TABLE tb_estudantes ADD nota DECIMAL(4,2) NOT NULL;

UPDATE tb_estudantes SET nota = 9.2 WHERE id = 1;
UPDATE tb_estudantes SET nota = 10 WHERE id = 2;
UPDATE tb_estudantes SET nota = 8.5 WHERE id = 3;
UPDATE tb_estudantes SET nota = 7.5 WHERE id = 4;
UPDATE tb_estudantes SET nota = 6 WHERE id = 5;

INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco, nota) VALUES ("Camille","5ª série","2016-6-24","11985962413","Rua 22 de Abril, 10 - CEP 03368-100", 7.1);
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco, nota) VALUES ("Otavio","4ª série","2015-5-3","11987459856","Rua Gomes Costa, 81 - CEP 03361-100", 5);
INSERT INTO tb_estudantes(nome, serie, dataNascimento, telefone, endereco, nota) VALUES ("Kaliane","7ª série","2014-4-1","11999856862","Rua Antonio Martins, 55 - CEP 03365-100", 8);

UPDATE tb_estudantes SET dataNascimento = "2017-1-11" WHERE id = 2;
UPDATE tb_estudantes SET nome = "Alessandro" WHERE id = 3;

SELECT * FROM tb_estudantes WHERE nota > 7.0;
SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes SET nota = 5.5 WHERE id = 6;