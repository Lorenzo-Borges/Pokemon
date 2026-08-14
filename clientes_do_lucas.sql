CREATE TABLE clientes(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(25) NOT NULL,
	documento VARCHAR(15) NOT NULL,
	telefone CHAR(14) NOT NULL
);

INSERT INTO clientes(nome, documento, telefone) VALUES ('Cleitinho', '525.645.245-70', '(23)90427-5412');

INSERT INTO clientes(nome, documento, telefone) VALUES ('Welington', '604.209.775-60', '(24)92439-8766');

INSERT INTO clientes(nome, documento, telefone) VALUES ('Jubileu Ambrosio', '093.576.384-67', '(25)96783-2457');

DROP TABLE clientes;

SELECT id, nome, documento, telefone FROM clientes;