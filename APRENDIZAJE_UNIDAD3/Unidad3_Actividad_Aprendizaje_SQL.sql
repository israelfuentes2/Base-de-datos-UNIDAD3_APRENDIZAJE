
CREATE DATABASE finanzas_familiares_v2;
USE finanzas_familiares_v2;

CREATE TABLE Ciudad(
 idCiudad INT AUTO_INCREMENT PRIMARY KEY,
 nombreCiudad VARCHAR(100) NOT NULL,
 departamento VARCHAR(100) NOT NULL
);

CREATE TABLE Miembro(
 idMiembro INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(120) NOT NULL,
 tipoMiembro VARCHAR(60),
 fechaNac DATE,
 idCiudad INT,
 FOREIGN KEY(idCiudad) REFERENCES Ciudad(idCiudad)
);

CREATE TABLE Ingreso(
 idIngreso INT AUTO_INCREMENT PRIMARY KEY,
 idMiembro INT,
 tipoIngreso VARCHAR(80),
 monto DECIMAL(10,2),
 fechaIngreso DATE,
 FOREIGN KEY(idMiembro) REFERENCES Miembro(idMiembro)
);

CREATE TABLE Gasto(
 idGasto INT AUTO_INCREMENT PRIMARY KEY,
 idMiembro INT,
 categoria VARCHAR(80),
 valor DECIMAL(10,2),
 fechaGasto DATE,
 FOREIGN KEY(idMiembro) REFERENCES Miembro(idMiembro)
);
