CREATE TABLE categorias(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(15) NOT NULL
);

INSERT INTO categorias (nome) VALUES ('Encantamento');
INSERT INTO categorias (nome) VALUES ('Terreno');
INSERT INTO categorias (nome) VALUES ('Criatura');
INSERT INTO categorias (nome) VALUES ('Magica');

SELECT * FROM categorias;

CREATE TABLE cores(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(15) NOT NULL
);

INSERT INTO cores (nome) VALUES ('Preto');
INSERT INTO cores (nome) VALUES ('Branco');
INSERT INTO cores (nome) VALUES ('Azul');
INSERT INTO cores (nome) VALUES ('Vermelho');
INSERT INTO cores (nome) VALUES ('Verde');

CREATE TABLE cartas(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(25),
	id_categoria INT NOT NULL,
	id_cor INT NOT NULL,
	preco NUMERIC (10,2) NOT NULL
);

INSERT INTO cartas (nome, id_categoria, id_cor, preco) VALUES 
('Lightning Bolt', 4, 4, 12.50),
('Counterspell', 4, 3, 8.90),
('Llanowar Elves', 3, 5, 5.50),
('Swords to Plowshares', 1, 2, 9.90),
('Dark Ritual', 4, 1, 11.00),
('Birds of Paradise', 3, 5, 85.00),
('Path to Exile', 1, 2, 18.50),
('Rhystic Study', 4, 3, 95.00),
('Demonic Tutor', 3, 1, 120.00),
('Cultivate', 4, 5, 6.90)

SELECT
	cartas.nome,
	categorias.nome,
	cores.nome,
	cartas.preco
FROM cartas
INNER JOIN categorias ON id_categoria = categorias.id
INNER JOIN cores ON id_cor = cores.id;
	
