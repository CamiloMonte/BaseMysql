-- Listar las citas con el nombre del paciente, del médico y el servicio médico
SELECT 
    Citas.Id_cita,
    Citas.Fecha,
    Citas.Hora,
    Pacientes.P_nombre,
    Pacientes.P_apellido,
    Medicos.Nombre_m,
    Medicos.Apellido_m,
    Servicios_medicos.Tipo_servicio,
    Citas.Costo_total
FROM 
    Citas
INNER JOIN Pacientes ON Citas.Id_paciente = Pacientes.Id_paciente
INNER JOIN Medicos ON Citas.Id_medico = Medicos.Id_medico
INNER JOIN Servicios_medicos ON Citas.Id_serviciomedico = Servicios_medicos.Id_serviciomedico;


--  Mostrar los médicos con su especialidad
SELECT 
Medicos.Id_medico AS ID,
Nombre_m AS Nombre ,
Apellido_m  AS Apellido ,
Especialidades.Tipo_especialidad AS Especialidad
FROM  Medicos
  INNER JOIN Especialidades ON Medicos.Id_especialidad = Especialidades.Id_especialidad;


-- Listar los equipos usados por cada servicio médico
SELECT 
Equipos_medicos.Tipo_equipo AS Equipo,
Servicios_medicos.Tipo_servicio As Servicio
FROM 
   Servicios_medicos
INNER JOIN Equipos_medicos ON Servicios_medicos.Id_serviciomedico = Equipos_medicos.Id_serviciomedico;

-- Listar todos los pacientes y citas con null
SELECT
Pacientes.Id_paciente,
Pacientes.P_nombre,
Pacientes.P_apellido,
Pacientes.P_nombre,
Pacientes.N_documento,
Citas.Id_cita,
Citas.Fecha,
Citas.Hora,
Citas.Costo_total
FROM
Pacientes
left join 
Citas on Pacientes.Id_paciente = Citas.Id_paciente;

--  Todos los servicios médicos y los equipos asociados (aunque no tengan ninguno)
SELECT 
    Servicios_medicos.Id_serviciomedico,
    Servicios_medicos.Tipo_servicio AS Servicio_Medico,
    Equipos_medicos.Id_equipomedico,
    Equipos_medicos.Tipo_equipo AS Equipo_Medico
FROM 
    Servicios_medicos
LEFT JOIN Equipos_medicos ON Servicios_medicos.Id_serviciomedico = Equipos_medicos.Id_serviciomedico;

-- Todos los médicos y las citas que atienden (aunque no tengan citas)
SELECT 
    Medicos.Id_medico,
    Medicos.Nombre_m,
    Medicos.Apellido_m,
    Especialidades.Tipo_especialidad,
    Citas.Id_cita,
    Citas.Fecha,
    Citas.Hora,
    Citas.Costo_total
FROM 
    Medicos
LEFT JOIN Especialidades ON Medicos.Id_especialidad = Especialidades.Id_especialidad
LEFT JOIN Citas ON Medicos.Id_medico = Citas.Id_medico;


--  Todas las citas y los pacientes que corresponden (si alguna cita no tiene paciente, aparece NULL)
SELECT 
    Citas.Id_cita,
    Citas.Fecha,
    Citas.Hora,
    Citas.Costo_total,
    Pacientes.Id_paciente,
    Pacientes.P_nombre,
    Pacientes.P_apellido,
    Pacientes.N_documento
FROM 
    Citas
LEFT JOIN Pacientes ON Citas.Id_paciente = Pacientes.Id_paciente;


-- 5.8 Todas las especialidades y sus médicos (si alguna especialidad no tiene médicos, mostrarla igual)
SELECT 
    Especialidades.Id_especialidad,
    Especialidades.Tipo_especialidad,
    Medicos.Id_medico,
    Medicos.Nombre_m,
    Medicos.Apellido_m
FROM 
    Especialidades
LEFT JOIN Medicos ON Especialidades.Id_especialidad = Medicos.Id_especialidad;


--  Todos los equipos médicos y los servicios donde se usan (aunque no pertenezcan a ningún servicio)
SELECT 
    Equipos_medicos.Id_equipomedico,
    Equipos_medicos.Tipo_equipo AS Equipo_Medico,
    Servicios_medicos.Id_serviciomedico,
    Servicios_medicos.Tipo_servicio AS Servicio_Medico
FROM 
    Equipos_medicos
LEFT JOIN Servicios_medicos ON Equipos_medicos.Id_serviciomedico = Servicios_medicos.Id_serviciomedico;
