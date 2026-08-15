CREATE TABLE estados(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(25) NOT NULL,
	sigla CHAR(2) NOT NULL
);

INSERT INTO estados(nome, sigla) VALUES('Parana', 'PR');
INSERT INTO estados(nome, sigla) VALUES('Minas Gerais', 'MG');

SELECT nome FROM estados;

SELECT * FROM estados ORDER BY sigla ASC;

SELECT * FROM estados ORDER BY nome DESC;

CREATE TABLE cidades(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(25) NOT NULL,
	quantidade_habitantes INT NOT NULL,
	id_estado INT NOT NULL,

	FOREIGN KEY (id_estado) REFERENCES estados(id)
);

INSERT INTO cidades(nome, quantidade_habitantes, id_estado) VALUES('Rolandia', '75000', 1);
INSERT INTO cidades(nome, quantidade_habitantes, id_estado) VALUES('Cascavel', '368000', 1);

INSERT INTO cidades(nome, quantidade_habitantes, id_estado) VALUES('Pintopolis', '7000', 2);
INSERT INTO cidades(nome, quantidade_habitantes, id_estado) VALUES('Passa Tempo', '8000', 2);

SELECT id, nome, quantidade_habitantes, id_estado FROM cidades;

SELECT CONCAT (nome, '-', quantidade_habitantes) FROM cidades;

SELECT
	cidades.id,
	cidades.nome,
	cidades.quantidade_habitantes,
	estados.nome,
	estados.sigla
FROM cidades
INNER JOIN estados ON (cidades.id_estado = estados.id);

CREATE TABLE bairros(
	id SERIAL PRIMARY KEY,
	id_cidade INT NOT NULL,
	nome VARCHAR(20) NOT NULL,

	FOREIGN KEY (id_cidade) REFERENCES cidades(id)
);

INSERT INTO bairros(id_cidade, nome) VALUES (6, 'Centro');
INSERT INTO bairros(id_cidade, nome) VALUES (6, 'Rolinha');
INSERT INTO bairros(id_cidade, nome) VALUES (7, 'Centro');
INSERT INTO bairros(id_cidade, nome) VALUES (7, 'Escama Norte');
INSERT INTO bairros(id_cidade, nome) VALUES (8, 'Centro');
INSERT INTO bairros(id_cidade, nome) VALUES (8, 'Ovo Esquerdo');
INSERT INTO bairros(id_cidade, nome) VALUES (9, 'Centro');
INSERT INTO bairros(id_cidade, nome) VALUES (9, 'Chocolate');

SELECT * FROM bairros;

SELECT
	cidades.id,
	bairros.nome
FROM bairros
INNER JOIN cidades ON (bairros.id_cidade = cidades.id);

SELECT
	estados.sigla,
	cidades.nome,
	bairros.nome
FROM bairros

INNER JOIN cidades ON (bairros.id_cidade = cidades.id);
INNER JOIN estados ON (cidades.id_estado = estados.id);

SELECT
    estados.sigla,
    cidades.nome AS cidade,
    bairros.nome AS bairro
FROM bairros
INNER JOIN cidades ON bairros.id_cidade = cidades.id
INNER JOIN estados ON cidades.id_estado = estados.id
ORDER BY
    estados.sigla ASC,
    cidades.nome ASC,
    bairros.nome ASC;

CREATE TABLE endereco(
	id SERIAL PRIMARY KEY,
	id_bairro INT NOT NULL,
	logradouro VARCHAR(50) NOT NULL,
	numero SMALLINT NOT NULL,
	cep CHAR(9),

	FOREIGN KEY (id_bairro) REFERENCES bairros(id)
);

INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (1, 'Rua roliça', 6969, '69101-999');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (2, 'Rua pentelhos', 2424, '69101-240');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (3, 'Rua vibora', 4728, '02952-764');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (4, 'Rua veneno', 0528, '59202-346');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (5, 'Rua bagomeu', 6767, '67676-767');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (6, 'Rua fimose', 9696, '69696-969');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (7, 'Rua bolacha', 1234, '12345-678');
INSERT INTO endereco(id_bairro, logradouro, numero, cep) VALUES (8, 'Rua biscoito', 4321, '87654-321');

SELECT * FROM endereco;

SELECT 
	endereco.logradouro,
	bairros.nome,
	endereco.id_bairro
FROM endereco
INNER JOIN bairros ON bairros.id = id_bairro;

SELECT 
	endereco.logradouro,
	bairros.nome,
	cidades.nome
FROM endereco
INNER JOIN bairros ON bairros.id = id_bairro
INNER JOIN cidades ON cidades.id = id_cidade;

SELECT 
	estados.nome,
	cidades.nome,
	bairros.nome,
	endereco.logradouro
FROM endereco
INNER JOIN bairros ON bairros.id = id_bairro
INNER JOIN cidades ON cidades.id = id_cidade
INNER JOIN estados ON estados.id = id_estado;


