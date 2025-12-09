SELECT 
    *
FROM 
    Citas
WHERE 
    Id_medico = 3000 
    AND Id_serviciomedico = 20;
    
    
    
    
    SELECT 
    *
FROM 
    Pacientes
WHERE 
    P_nombre LIKE 'Ana%';
    
    
    
    SELECT 
    *
FROM 
    Citas
WHERE 
    Fecha BETWEEN '2025-05-01' AND '2025-06-25';
    
    
    SELECT 
    M.Nombre_m, 
    M.Apellido_m, 
    E.Tipo_especialidad
FROM 
    Medicos AS M
JOIN 
    Especialidades AS E ON M.Id_especialidad = E.Id_especialidad
WHERE 
    E.Tipo_especialidad IN ('Cardiología', 'Neurología', 'Pediatría');
    
    
    SELECT 
    N_documento AS Identificacion,
    P_nombre,
    P_apellido,
    Edad,
    Estado_p
FROM 
    Pacientes
WHERE 
    Estado_p = 'Fallecio';