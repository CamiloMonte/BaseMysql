CREATE DATABASE IF NOT EXISTS Clinica;
USE Clinica;

CREATE TABLE IF NOT EXISTS Pacientes(
Id_paciente INT AUTO_INCREMENT PRIMARY KEY,
N_documento INT(10) NOT NULL UNIQUE,
P_nombre VARCHAR(20) NOT NULL,
S_nombre VARCHAR(20) NULL,
P_apellido VARCHAR(20) NOT NULL,
S_apellido VARCHAR(20) NULL,
Estado_p VARCHAR(50),
Correo VARCHAR(30),
Direccion VARCHAR(20),
Edad tinyint
);


CREATE TABLE IF NOT EXISTS Especialidades(
Id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
Tipo_especialidad VARCHAR(25)
);

CREATE TABLE IF NOT EXISTS Servicios_medicos(
Id_serviciomedico INT AUTO_INCREMENT PRIMARY KEY,
Tipo_servicio VARCHAR(50)
);


CREATE TABLE IF NOT EXISTS Equipos_medicos(
Id_equipomedico INT AUTO_INCREMENT PRIMARY KEY,
Tipo_equipo VARCHAR(50),
Id_serviciomedico INT,

CONSTRAINT fk_servicio FOREIGN KEY (Id_serviciomedico) REFERENCES Servicios_medicos(Id_serviciomedico)
);


CREATE TABLE IF NOT EXISTS Medicos(
Id_medico INT AUTO_INCREMENT PRIMARY KEY,
Nombre_m VARCHAR(20) NOT NULL,
Apellido_m VARCHAR(20) NOT NULL,
Id_especialidad INT,

CONSTRAINT fk_especialidad FOREIGN KEY (Id_especialidad) REFERENCES Especialidades(Id_especialidad)
);

CREATE TABLE IF NOT EXISTS Citas(
Id_cita INT AUTO_INCREMENT PRIMARY KEY,
Fecha DATE,
Hora TIME,
Costo_total DECIMAL(10,2),
Id_medico INT,
Id_paciente INT,
Id_serviciomedico INT,

CONSTRAINT fk_medico FOREIGN KEY (Id_medico) REFERENCES Medicos(Id_medico),
CONSTRAINT fk_paciente FOREIGN KEY (Id_paciente) REFERENCES Pacientes(Id_paciente),
CONSTRAINT fk_serviciomedi FOREIGN KEY (Id_serviciomedico) REFERENCES Servicios_medicos(Id_serviciomedico)
);


CREATE TABLE IF NOT EXISTS Servicios_equipos(
Id_servicioequipo INT AUTO_INCREMENT PRIMARY KEY,
Id_serviciomedico INT NOT NULL,
Id_equipomedico INT NOT NULL,
Costo_adicional DECIMAL(10,2),
    

CONSTRAINT fk_serviciomedico FOREIGN KEY (Id_serviciomedico) REFERENCES Servicios_medicos(Id_serviciomedico),
CONSTRAINT fk_equipomedico FOREIGN KEY (Id_equipomedico) REFERENCES Equipos_medicos(Id_equipomedico)
);

