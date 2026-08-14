CREATE TABLE bebidas(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(20) NOT NULL,
	valor NUMERIC(10, 2) NOT NULL,
	tipo VARCHAR(15) NOT NULL
);

INSERT INTO bebidas (nome, valor, tipo) VALUES ('Choco Leite', 9.99, 'Achocolatado');

INSERT INTO bebidas (nome, valor, tipo) VALUES ('Chivas', 129.90, 'Alcoolica');

INSERT INTO bebidas (nome, valor, tipo) VALUES ('Monster Mango Loco', 11.99, 'Energetico');

INSERT INTO bebidas (nome, valor, tipo) VALUES ('Cha Mate Leão', 5, 'Cha');

INSERT INTO bebidas (nome, valor, tipo) VALUES ('Guarana Lata', 7.5, 'Refrigerante');

SELECT id, nome, valor, tipo FROM bebidas;