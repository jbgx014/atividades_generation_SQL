CREATE DATABASE db_recursoshumanos;

USE db_recursoshumanos;

CREATE TABLE tb_recursoshumanos(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(255) NOT NULL, 
    salario DECIMAL(8,2) NOT NULL,
    dataNascimento DATE NOT NULL,
    departamento VARCHAR(255) NOT NULL
);

INSERT INTO tb_recursoshumanos(nome, cargo, salario, dataNascimento, departamento) VALUES ("Ana Sampaio","Analista Pleno",6000.00, "1996-12-15", "Marketing");
INSERT INTO tb_recursoshumanos(nome, cargo, salario, dataNascimento, departamento) VALUES ("Vivian Rosetto","Analista Junior",4000.00, "1999-6-11", "TI");
INSERT INTO tb_recursoshumanos(nome, cargo, salario, dataNascimento, departamento) VALUES ("Otavio Barbosa","Gerente",20000.00, "1985-1-5", "RH");
INSERT INTO tb_recursoshumanos(nome, cargo, salario, dataNascimento, departamento) VALUES ("Cecilia Bastos","CEO",100000.00, "1975-2-7", "Executivo");
INSERT INTO tb_recursoshumanos(nome, cargo, salario, dataNascimento, departamento) VALUES ("Valentina Bittencourt","Jovem Aprendiz",1500.00, "2008-1-30", "Logística");

SELECT * FROM tb_recursoshumanos;

SELECT * FROM tb_recursoshumanos WHERE salario > 2000.00;

SELECT * FROM tb_recursoshumanos WHERE salario < 2000.00;

UPDATE tb_recursoshumanos SET cargo = "Analista Sênior" WHERE id = 1;
UPDATE tb_recursoshumanos SET salario = 7500.00 WHERE id = 1;
