-- Crear la secuencia para autoincrementar el ID
CREATE SEQUENCE IF NOT EXISTS patient_generator START WITH 1 INCREMENT BY 1;

-- Crear la tabla Patient
CREATE TABLE IF NOT EXISTS patient
(
    id                INT PRIMARY KEY,
    publicId          UUID             NOT NULL,
    name              VARCHAR(255)     NOT NULL,
    email             VARCHAR(255) UNIQUE NOT NULL,
    address           VARCHAR(255)     NOT NULL,
    birthDate         DATE             NOT NULL,
    registrationDate  DATE             NOT NULL
    );


/* POSTGRESS
 CREATE TABLE IF NOT EXISTS patient
(
    id                INT PRIMARY KEY DEFAULT nextval('patient_generator'),
    publicId          UUID             NOT NULL,
    name              VARCHAR(255)     NOT NULL,
    email             VARCHAR(255) UNIQUE NOT NULL,
    address           VARCHAR(255)     NOT NULL,
    birthDate         DATE             NOT NULL,
    registrationDate  DATE             NOT NULL
    );
 */

-- Insertar 10 pacientes ficticios (id autogenerado usando la secuencia)
INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'a1b2c3d4-e001-12d3-a456-426614170001',
             'Lucas Moreno',
             'lucas.moreno@example.com',
             'Calle Mayor 12, Sevilla, España',
             '1987-07-21',
             '2024-01-15');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'a1b2c3d4-e002-12d3-a456-426614170002',
             'Mariana Torres',
             'mariana.torres@example.com',
             'Avenida Diagonal 45, Barcelona, España',
             '1991-03-10',
             '2023-12-05');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'a1b2c3d4-e003-12d3-a456-426614170003',
             'Diego Rivera',
             'diego.rivera@example.com',
             'Calle de Alcalá 78, Madrid, España',
             '1979-11-30',
             '2022-06-22');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'a1b2c3d4-e004-12d3-a456-426614170004',
             'Valeria Gómez',
             'valeria.gomez@example.com',
             'Calle Larios 5, Málaga, España',
             '1985-05-18',
             '2023-05-20');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'a1b2c3d4-e005-12d3-a456-426614170005',
             'Sebastián Díaz',
             'sebastian.diaz@example.com',
             'Calle del Mar 10, Valencia, España',
             '1993-09-12',
             '2024-03-10');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'b2c3d4e5-e006-12d3-a456-426614170006',
             'Camila Rojas',
             'camila.rojas@example.com',
             'Paseo de Gracia 23, Barcelona, España',
             '1982-01-05',
             '2023-08-15');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'b2c3d4e5-e007-12d3-a456-426614170007',
             'Andrés Herrera',
             'andres.herrera@example.com',
             'Gran Vía 101, Madrid, España',
             '1976-12-22',
             '2024-02-28');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'b2c3d4e5-e008-12d3-a456-426614170008',
             'Isabel Sánchez',
             'isabel.sanchez@example.com',
             'Calle Betis 8, Sevilla, España',
             '1990-08-16',
             '2023-06-12');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'b2c3d4e5-e009-12d3-a456-426614170009',
             'Matías Vargas',
             'matias.vargas@example.com',
             'Calle de Serrano 56, Madrid, España',
             '1984-03-03',
             '2023-01-18');

INSERT INTO patient (id, publicId, name, email, address, birthDate, registrationDate)
VALUES (NEXT VALUE FOR patient_generator,
             'b2c3d4e5-e010-12d3-a456-426614170010',
             'Lucía Fernández',
             'lucia.fernandez@example.com',
             'Calle Rosario 14, Málaga, España',
             '1988-10-25',
             '2024-04-01');
