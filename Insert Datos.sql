INSERT INTO Pacientes (Id_paciente,N_documento, P_nombre, S_nombre, P_apellido, S_apellido, Estado_p, Correo, Direccion,Edad) VALUES
(01,1012345678, "Andrés", "Felipe", "Díaz", "Rojas", "Vivo", "andres.d@mail.com", "Calle 10 #5",35),
(02,1029876543, "Sofía", "", "Molina", "Vega", "En coma", "sofia.m@mail.com", "Av. 20 #12",56),
(03,1034567890, "Pedro", "José", "García", "Sierra", "Fallecio", "pedro.g@mail.com", "Cra. 50 #8",47),
(04,1034567876, "Ana", "", "García", "", "Fallecio", "anag@mail.com", "Cra. 50 #8",69),
(05,1034567894, "Maria", "José", "Salazar", "", "En coma", "mariag@mail.com", "Cra. 50 #8",38);

INSERT INTO Especialidades (Id_especialidad,Tipo_especialidad) VALUES
(1,"Cardiología"),
(2,"Pediatría"),
(3,"Dermatología"),
(4,"Neurología"),
(5,"Medicina General");


INSERT INTO Servicios_medicos (Id_serviciomedico,Tipo_servicio) VALUES
(10,"Consulta Médica"),
(20,"Análisis de Laboratorio"),
(30,"Radiografía"),
(40,"Cirugía Ambulatoria"),
(50,"Terapia Física");


INSERT INTO Equipos_medicos (Id_equipomedico,Tipo_equipo, Id_serviciomedico) VALUES
(100,"Electrocardiógrafo", 10),
(200,"Máquina de Rayos X", 30),
(300,"Mesa de Exámenes", 10), 
(400,"Resonancia Magnética", 30),
(500,"Kit de Laboratorio", 20); 

INSERT INTO Medicos (Id_medico,Nombre_m, Apellido_m, Id_especialidad) VALUES
(1000,"Juan", "Pérez", 1),
(2000,"Ana", "Gómez", 2),
(3000,"Carlos", "López", 3),
(4000,"María", "Rodríguez", 4),
(5000,"Luis", "Soto", 5);

INSERT INTO Citas (Id_cita,Fecha, Hora, Costo_total, Id_medico, Id_paciente, Id_serviciomedico) VALUES
(1,"2025-5-10", '10:00:00', 8000, 5000, 01, 10),
(2,"2025-6-10", '11:30:00', 12050, 1000, 02, 30),
(3,"2025-5-11", '09:00:00', 5000, 3000, 03, 20),
(4,"2025-12-11", '09:00:00', 5000, 3000, 03, 20),
(5,"2025-12-11", '09:00:00', 5000, 2000, 03, 20);


INSERT INTO Servicios_equipos (Id_servicioequipo,Id_serviciomedico, Id_equipomedico, Costo_adicional) VALUES
(001,10, 100, 3000),
(002,20, 200, 5000), 
(003,30, 300, 12000),
(004,40, 500, 16000),
(005,50, 400, 17000);