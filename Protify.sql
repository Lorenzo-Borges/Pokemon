DROP TABLE IF EXISTS albuns;
DROP TABLE IF EXISTS artistas;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS generos;

CREATE TABLE generos(
	id SERIAL PRIMARY KEY,
	nome TEXT NOT NULL
);

-- Consultar os registros na tabela de generos
SELECT id, nome FROM generos;

-- Inserir registro na tabela de generos
INSERT INTO generos (nome) VALUES ('Rock');
INSERT INTO generos (nome) VALUES ('Sertanejo');
INSERT INTO generos (nome) VALUES ('Pop');


/*
Tipos de dados:
INTEGER 			Número inteiro 2 bilhoes negativos ou positivos
BIGINT 				Número inteiro gigante
SERIAL 				Número inteiro que auto incrementa
NUMERIC(10,2)		Decimal exato => utilizado para dinheiro
REAL/DOUBLE 		Decimal aproximado
TEXT				Texto de qualquer tamanho
VARCHAR(n)			Texto com limite
CHAR(2)				Texto de tamanho fixo
BOOLEAN				TRUE/FALSE/null
DATE				Data sem hora
TIMESTAMP			Data e hora
*/

CREATE TABLE artistas (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(20) NOT NULL,
	pais CHAR(2) NOT NULL,
	ano_estreia SMALLINT NOT NULL,
	ativo BOOLEAN NOT NULL
);

INSERT INTO artistas (nome, pais, ano_estreia, ativo) VALUES
('Linkin Park', 'US', 2000, TRUE),
('Michael Jackson', 'US', 1964, TRUE),
('Taylor Swift', 'US', 2003, FALSE),
('Chitãozinho & Xororó', 'BR', 1980, TRUE),
('Justin Biber', 'CA', 2009, TRUE),
('Restart', 'BR', 2010, TRUE);

SELECT id, nome, pais, ano_estreia, ativo FROM artistas;

CREATE TABLE usuarios (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(50) NOT NULL,
	email VARCHAR(150) NOT NULl,
	data_cadastro TIMESTAMP NOT NULL, 
	plano VARCHAR(10) NOT NULL,
	pais CHAR(2) NOT NULL
);

INSERT INTO usuarios (nome, email, data_cadastro, plano, pais) VALUES
('Lorenzo', 'lorenzo@dagalera.com', '2018-09-02 20:39:40', 'gratuito', 'BR');

INSERT INTO usuarios (nome, email, data_cadastro, plano, pais) VALUES
('Augusto', 'augusto@email.com', '2026-08-01 23:49:59', 'premium', 'BR');

INSERT INTO usuarios (nome, email, data_cadastro, plano, pais) VALUES
('Enzo', 'enzo@hotmail.com', '2026-08-02 20:31:33', 'familia', 'BR');

SELECT id, nome, email, data_cadastro, plano, pais FROM usuarios;


-- DROP TABLE albuns;

CREATE TABLE albuns(
	id SERIAL PRIMARY KEY,
	id_artista INT NOT NULL,
	titulo VARCHAR(100) NOT NULL,
	ano SMALLINT NOT NULL,

	FOREIGN KEY(id_artista) REFERENCES artistas(id)
);

INSERT INTO albuns (id_artista, titulo, ano) VALUES
(5, 'Purpouse', 2015);

INSERT INTO albuns (id_artista, titulo, ano) VALUES
(1, 'Hybrid Theory', 2001);

INSERT INTO albuns (id_artista, titulo, ano) VALUES
(4, 'Somos Apaixonados', 1982);

INSERT INTO albuns (id_artista, titulo, ano) VALUES
(3, 'Red', 2012);

INSERT INTO albuns (id_artista, titulo, ano) VALUES
(6, 'Geração Z', 2011);

SELECT id, id_artista, titulo, ano FROM albuns;

SELECT 
	albuns.id,
	artistas.nome,
	albuns.id_artista,
	albuns.titulo,
	albuns.ano
FROM albuns
INNER JOIN artistas ON (albuns.id_artista = artistas.id);

CREATE TABLE musicas(
	id SERIAL PRIMARY KEY,
	id_album INT NOT NULL,
	FOREIGN KEY (id_album) REFERENCES albuns (id),
	titulo VARCHAR(100) NOT NULL,
	id_genero INT NOT NULL,
	FOREIGN KEY (id_genero) REFERENCES generos (id),
	duracao TIME NOT NULL
);

INSERT INTO musicas (id_album, titulo, id_genero, duracao) VALUES
(2, 'In the end', 1, '3:29');

INSERT INTO musicas (id_album, titulo, id_genero, duracao) VALUES
(3, 'Fio de cabelo', 2, '2:50');

INSERT INTO musicas (id_album, titulo, id_genero, duracao) VALUES
(2, 'Numb', 1, '3:08');

INSERT INTO musicas (id_album, titulo, id_genero, duracao) VALUES
(1, 'Sorry', 3, '3:26');

SELECT id, id_album, titulo, id_genero, duracao FROM musicas;

SELECT
	-- musicas.id,
	albuns.titulo AS "Album",
	-- musicas.id_album,
	musicas.titulo AS "Musica",
	generos.nome AS "Genero",
	-- musica.id_genero,
	musicas.duracao AS "Duração"
FROM musicas
INNER JOIN albuns ON (musicas.id_album = albuns.id)
INNER JOIN generos ON (musicas.id_genero = generos.id);

	
-- PK Primary Key => Chave Primaria (identificador do registro na tabela, deve ser único)
-- FK Foreign Key => Chave Estrangeiro (relacionamento entre um registro de uma tabela e outro registro)

--#########################################################################################--

CREATE TABLE pokemon(
	id SERIAL PRIMARY KEY,
	codigo CHAR(4) NOT NULL,
	nome VARCHAR(20) NOT NULL,
	descricao TEXT NOT NULL,
	altura DOUBLE PRECISION NOT NULL,
	peso DOUBLE PRECISION NOT NULL,
	sexo CHAR(1) NOT NULL,
	categoria VARCHAR(15) NOT NULL,
	habilidades TEXT NOT NULL,
	tipo_1 CHAR(10) NOT NULL,
	tipo_2 CHAR(10) NULL,
	fraqueza_1 CHAR(10) NULL,
	fraqueza_2 CHAR(10) NULL,
	fraqueza_3 CHAR(10) NULL,
	fraqueza_4 CHAR(10) NULL,
	estatistica_ps INTEGER NOT NULL,
	estatistica_atk INTEGER NOT NULL,
	estatistica_def INTEGER NOT NULL,
	estatistica_spatk INTEGER NOT NULL,
	estatistica_spdef INTEGER NOT NULL,
	estatistica_spd INTEGER NOT NULL,
	evolucao BOOLEAN NOT NULL
);

INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0212', 'Scyther', 'This Pokémon’s pincers, which contain steel, can crush any hard object they get ahold of into bits.', '1.8', '112.0', 'M', 'Pincer', 'Swarm/Technician', 'Bug', 'Steel', 'Fire*', NULL, NULL, NULL, 5, 8, 3, 4, 5, 4, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0249', 'Lugia', 'This Pokemon’s pincers, which contain steel, can crush any hard object they get ahold of into bits.', '5.2', '216.0', 'F', 'Diving', 'Pressure', 'Flying', 'Psychic', 'Ice', 'Eletric', 'Rock', 'Dark', 7, 6, 8, 6, 10, 7, FALSE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0612', 'Haroxus', 'This Pokémon nests in caves and abandoned mines. It is docile, but it will become incredibly angry if its tusks are touched, so beware.', '1.8', '105.5', 'M', 'Axe Jaw', 'Rivalry/MoldBreaker', 'Dragon', NULL, 'Ice', 'Fairy', NULL, NULL, 5, 9, 6, 4, 5, 6, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0937', 'Ceruledge', 'The fiery blades on its arms burn fiercely with the lingering resentment of a sword wielder who fell before accomplishing their goal.', '1.6', '62.0', 'F', 'Fire Blades', 'FlashFire', 'Fire', 'Ghost', 'Rock', 'Ground', 'Dark', 'Ghost', 5, 8, 5, 4, 6, 5, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0197', 'Umbreon', 'When exposed to the moon’s aura, the rings on its body glow faintly and it gains a mysterious power.', '1.0', '27.0', 'M', 'Fire Blades', 'Moonlight', 'Dark', NULL, 'Fight', 'Fairy', 'Bug', NULL, 6, 4, 7, 4, 8, 4, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0306', 'Aggron', 'Aggron has a horn sharp enough to perforate thick iron sheets. It brings down its opponents by ramming into them horn first.', '2.1', '360.0', 'M', 'Iron Armor', 'RockHead/Sturdy', 'Steel', 'Rock', 'Fight*', 'Water', 'Ground*', NULL, 4, 7, 11, 4, 4, 3, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0658', 'Greninja', 'It creates throwing stars out of compressed water. When it spins them and throws them at high speed, these stars can split metal in two.', '1.5', '40.0', 'M', 'Ninja', 'Torrent', 'Water', 'Dark', 'Fight', 'Eletric', 'Grass', 'Fairy', 5, 6, 4, 7, 5, 8, TRUE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0493', 'Arceus', 'According to the legends of Sinnoh, this Pokémon emerged from an egg and shaped all there is in this world.', '3.2', '320.0', 'M', 'Alfa', 'Multitype', 'Normal', NULL, 'Fight', NULL, NULL, NULL, 8, 8, 8, 8, 8, 8, FALSE);
INSERT INTO pokemon (codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao) VALUES
('0983', 'Kingambit', 'Only a Bisharp that stands above all others in its vast army can evolve into Kingambit.', '2.0', '120.0', 'M', 'Big Blade', 'SupremeOverlord/Defiant', 'Dark', 'Steel', 'Fight*', 'Ground', 'Fogo', NULL, 6, 8, 8, 4, 5, 3, TRUE);

SELECT id, codigo, nome, descricao, altura, peso, sexo, categoria, habilidades, tipo_1, tipo_2, fraqueza_1, fraqueza_2, fraqueza_3, fraqueza_4, estatistica_ps, estatistica_atk, estatistica_def, estatistica_spatk, estatistica_spdef, estatistica_spd, evolucao FROM pokemon;




/*
Tipos de dados:
INTEGER--------------NUMERO INTEIRO ENTRE 2 BI NEGATIVO OU POSITIVO
BIGINT---------------NUMERO INTEIRO GIGANTE
SERIAL---------------NUMERO INTEIRO QUE AUTO INCREMENTA
NUMERIC(10,2)--------DECIMAL EXATO => UTILIZADO PARA MOEDAS
REAL/DOUBLE----------DECIMAL APROXIMADO
TEXT-----------------TEXTO DE QUALQUER TAMANHO
VARCHAR(n)-----------TEXTO COM LIMITE DE CARACTERES
CHAR(2)--------------TEXTO COM TAMANHO FIXO
BOOLEAN--------------TRUE/FALSE/null
DATE-----------------DATA SEM HORA
TIMESTAMP------------DATA COM HORA
*/	

