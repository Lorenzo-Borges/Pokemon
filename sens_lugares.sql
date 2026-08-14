CREATE SEQUENCE contador MINVALUE 0 START WITH 0 INCREMENT BY 1;

CREATE TABLE mesas(
	id SERIAL PRIMARY KEY,
	numero VARCHAR(10) DEFAULT LPAD(nextval('contador')::TEXT, 3, '0'),
	lugares INTEGER NOT NULL
);

INSERT INTO mesas (lugares) VALUES (3);
INSERT INTO mesas (lugares) VALUES (4);
INSERT INTO mesas (lugares) VALUES (1);
INSERT INTO mesas (lugares) VALUES (5);
INSERT INTO mesas (lugares) VALUES (6);
INSERT INTO mesas (lugares) VALUES (0);
INSERT INTO mesas (lugares) VALUES (5);
INSERT INTO mesas (lugares) VALUES (2);
INSERT INTO mesas (lugares) VALUES (3);
INSERT INTO mesas (lugares) VALUES (6);

SELECT id, numero, lugares FROM mesas;
SELECT * FROM mesas WHERE lugares > 5;
SELECT * FROM mesas WHERE lugares = 5;
SELECT * FROM mesas WHERE lugares < 5;
SELECT * FROM mesas ORDER BY lugares DESC;