CREATE TABLE pratos_feitos(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(25),
	valor NUMERIC(10,2)
);

INSERT INTO pratos_feitos (nome, valor) VALUES ('X-Calota', 28.5);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Misto Quente', 12);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Salada', 12.50);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Prato Executivo', 25.99);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Pizza', 34.99);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Macarrão Carbonara', 30.5);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Batata Frita', 10);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Hamburguer Artesanal', 32);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Sushi', 44.99);
INSERT INTO pratos_feitos (nome, valor) VALUES ('Hot-Dog', 14.99);

SELECT id, nome, valor FROM pratos_feitos;
SELECT * FROM pratos_feitos WHERE valor > 30;
SELECT * FROM pratos_feitos WHERE valor < 15;
SELECT * FROM pratos_feitos ORDER BY valor ASC;