-- ============================================================================
-- SISTEMA DE CONTROL DE ASISTENCIA DE APRENDICES (SICA-ADSO)
-- Centro de Electricidad, Electrónica y Telecomunicaciones (CEET) - SENA
-- Programa: Tecnólogo en Análisis y Desarrollo de Software (ADSO) - Ficha 3388486
-- Archivo: 02_datos_y_consultas_dml.sql
-- Motor objetivo: MySQL 8.0+ (Ejecutar inmediatamente después de 01_estructura_ddl.sql)
-- ============================================================================

USE bd_control_asistencia;

-- ============================================================================
-- PARTE 1: INSERCIÓN DE DATOS REALISTAS DEL SENA CEET
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1.1. Catálogo de Roles (IDs 1 a 3)
-- ----------------------------------------------------------------------------
INSERT INTO roles (nombre_rol, descripcion) VALUES
('Administrador', 'Personal de Coordinación Académica y Apoyo Administrativo del CEET con control total.'),
('Instructor', 'Instructor técnico o transversal encargado de programar sesiones, tomar asistencia y validar excusas.'),
('Aprendiz', 'Estudiante matriculado en formación con acceso de solo lectura a su historial individual.');

-- ----------------------------------------------------------------------------
-- 1.2. Programas de Formación (IDs 1 a 3)
-- ----------------------------------------------------------------------------
INSERT INTO programas_formacion (codigo_programa, nombre_programa, nivel_formacion) VALUES
('228118', 'Análisis y Desarrollo de Software', 'Tecnólogo'),
('228106', 'Implementación de Infraestructura de Tecnologías de la Información y las Comunicaciones', 'Tecnólogo'),
('832418', 'Mantenimiento de Equipos de Cómputo', 'Técnico');

-- ----------------------------------------------------------------------------
-- 1.3. Fichas de Caracterización (IDs 1 a 3)
-- Nota: Fichas 1 y 2 están 'En ejecución' (permiten asistencia según RN-02);
--       Ficha 3 está 'Por iniciar' (bloqueada por trigger para toma de asistencia).
-- ----------------------------------------------------------------------------
INSERT INTO fichas (codigo_ficha, id_programa, jornada, fecha_inicio, fecha_fin, estado) VALUES
('228118', 1, 'Diurna', '2025-10-01', '2027-04-01', 'En ejecución'),
('2675890', 2, 'Nocturna', '2025-07-15', '2027-01-15', 'En ejecución'),
('2904512', 3, 'Fines de Semana', '2027-02-01', '2028-02-01', 'Por iniciar');

-- ----------------------------------------------------------------------------
-- 1.4. Usuarios del Sistema (IDs 1 a 19)
--   - ID 1: Administrador (Coordinación CEET)
--   - IDs 2 a 4: Instructores (incluye a Fabian Orlando Parra Velosa)
--   - IDs 5 a 14: 10 Aprendices de la Ficha 1 ('228118') [9 Activos, 1 Retirado]
--   - IDs 15 a 19: 5 Aprendices de la Ficha 2 ('2675890') [5 Activos]
-- ----------------------------------------------------------------------------
INSERT INTO usuarios (
    id_rol, id_ficha, tipo_documento, numero_documento, nombres, apellidos,
    correo_institucional, telefono, password_hash, estado
) VALUES
-- Administrador (ID 1)
(1, NULL, 'CC', '52841920', 'Claudia Patricia', 'Gómez Restrepo', 'cpgomez@sena.edu.co', '3104521890', SHA2('AdminCeet2026*', 256), 'Activo'),

-- Instructores (IDs 2 a 4)
(2, NULL, 'CC', '80145963', 'Fabian Orlando', 'Parra Velosa', 'fparrav@sena.edu.co', '3157894120', SHA2('InstParra2026*', 256), 'Activo'),
(2, NULL, 'CC', '1018452369', 'Sandra Milena', 'Cárdenas Ortiz', 'smcardenas@sena.edu.co', '3204569871', SHA2('InstSandra2026*', 256), 'Activo'),
(2, NULL, 'CC', '79854123', 'Jorge Enrique', 'Buitrago Salazar', 'jebuitrago@sena.edu.co', '3009876543', SHA2('InstJorge2026*', 256), 'Activo'),

-- Aprendices Ficha 1 - '228118' (IDs 5 a 14)
(3, 1, 'CC', '1141321647', 'Miguel Angel', 'Rojas Lugo', 'marojas647@soy.sena.edu.co', '3112345678', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'TI', '1032489512', 'Valeria Sofía', 'Acosta Mendoza', 'vsacosta512@soy.sena.edu.co', '3123456789', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1019874521', 'Andrés Felipe', 'Benavides Torres', 'afbenavides521@soy.sena.edu.co', '3134567890', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1023965841', 'Camila Andrea', 'Castellanos Peña', 'cacastellanos841@soy.sena.edu.co', '3145678901', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1000458962', 'Juan Sebastián', 'Díaz Quintero', 'jsdiaz962@soy.sena.edu.co', '3156789012', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'PPT', '6589412', 'Mariana Alejandra', 'Escalante Rivas', 'maescalante412@soy.sena.edu.co', '3167890123', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1014258963', 'Brayan Stiven', 'Gutiérrez Mora', 'bsgutierrez963@soy.sena.edu.co', '3178901234', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1026589741', 'Laura Daniela', 'Hernández Vargas', 'ldhernandez741@soy.sena.edu.co', '3189012345', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'TI', '1034567891', 'Kevin Santiago', 'Pineda Beltrán', 'kspineda891@soy.sena.edu.co', '3190123456', SHA2('Apren2026*', 256), 'Activo'),
(3, 1, 'CC', '1012369852', 'Nicolás Esteban', 'Zambrano León', 'nezambrano852@soy.sena.edu.co', '3201234567', SHA2('Apren2026*', 256), 'Retirado'),

-- Aprendices Ficha 2 - '2675890' (IDs 15 a 19)
(3, 2, 'CC', '1022456987', 'Paula Andrea', 'Alarcón Suárez', 'paalarcon987@soy.sena.edu.co', '3212345678', SHA2('Apren2026*', 256), 'Activo'),
(3, 2, 'CC', '1015478963', 'Cristian Camilo', 'Lozano Prieto', 'cclozano963@soy.sena.edu.co', '3223456789', SHA2('Apren2026*', 256), 'Activo'),
(3, 2, 'CE', '854123', 'Valentina', 'Morales Castaño', 'vmorales123@soy.sena.edu.co', '3234567890', SHA2('Apren2026*', 256), 'Activo'),
(3, 2, 'CC', '1030654789', 'Jhonatan David', 'Ospina Ramírez', 'jdospina789@soy.sena.edu.co', '3245678901', SHA2('Apren2026*', 256), 'Activo'),
(3, 2, 'CC', '1018963254', 'Diana Carolina', 'Velásquez Pardo', 'dcvelasquez254@soy.sena.edu.co', '3256789012', SHA2('Apren2026*', 256), 'Activo');

-- ----------------------------------------------------------------------------
-- 1.5. Asignación Académica Instructor - Ficha (6 asignaciones N:M)
-- ----------------------------------------------------------------------------
INSERT INTO instructor_ficha (id_instructor, id_ficha, fecha_asignacion, estado) VALUES
(2, 1, '2025-10-01', 'Activo'),
(2, 2, '2025-10-05', 'Activo'),
(3, 1, '2025-10-01', 'Activo'),
(3, 3, '2026-11-20', 'Activo'),
(4, 2, '2025-07-15', 'Activo'),
(4, 1, '2025-11-01', 'Activo');

-- ----------------------------------------------------------------------------
-- 1.6. Sesiones de Formación Programadas (IDs 1 a 10 en noviembre de 2026)
--   - IDs 1 a 6: Ficha 1 ('228118' - En ejecución)
--   - IDs 7 a 10: Ficha 2 ('2675890' - En ejecución)
-- ----------------------------------------------------------------------------
INSERT INTO sesiones_formacion (
    id_ficha, id_instructor, competencia, fecha_sesion, hora_inicio, hora_fin,
    ambiente_formacion, observaciones_sesion
) VALUES
-- Sesiones Ficha 1 (228118)
(1, 2, 'Construcción de Bases de Datos Relacionales MySQL', '2026-11-03', '07:00:00', '13:00:00', 'Ambiente 304 - Software CEET', 'Modelado lógico y normalización hasta 3FN'),
(1, 2, 'Construcción de Bases de Datos Relacionales MySQL', '2026-11-05', '07:00:00', '13:00:00', 'Ambiente 304 - Software CEET', 'Implementación DDL, llaves foráneas y triggers'),
(1, 3, 'Análisis y Especificación de Requerimientos IEEE 830', '2026-11-10', '07:00:00', '13:00:00', 'Ambiente 302 - Análisis CEET', 'Documentación de reglas de negocio y criterios de aceptación'),
(1, 2, 'Desarrollo de Consultas Avanzadas SQL (DML)', '2026-11-12', '07:00:00', '13:00:00', 'Ambiente 304 - Software CEET', 'Consultas multitabla INNER/LEFT JOIN y agregaciones'),
(1, 4, 'Control de Versiones con Git y GitHub', '2026-11-17', '07:00:00', '13:00:00', 'Laboratorio 201 - Telemática', 'Gestión de ramas, commits y repositorio remoto'),
(1, 2, 'Seguridad y Control de Acceso RBAC en MySQL', '2026-11-19', '07:00:00', '13:00:00', 'Ambiente 304 - Software CEET', 'Privilegios GRANT y REVOKE por perfil'),

-- Sesiones Ficha 2 (2675890)
(2, 4, 'Configuración de Servicios de Red Linux', '2026-11-04', '18:00:00', '22:00:00', 'Laboratorio 105 - Redes CEET', 'Implementación de servidores DNS y DHCP'),
(2, 4, 'Seguridad Perimetral y Firewalls', '2026-11-06', '18:00:00', '22:00:00', 'Laboratorio 105 - Redes CEET', 'Configuración de políticas de filtrado de paquetes'),
(2, 2, 'Administración de Motores de Bases de Datos', '2026-11-11', '18:00:00', '22:00:00', 'Ambiente 304 - Software CEET', 'Respaldos lógicos y auditoría en MySQL 8.0'),
(2, 4, 'Virtualización y Contenedores Docker', '2026-11-18', '18:00:00', '22:00:00', 'Laboratorio 105 - Redes CEET', 'Despliegue de servicios contenerizados');

-- ----------------------------------------------------------------------------
-- 1.7. Registro de Asistencias (IDs 1 a 42)
-- Cumple:
--   * Todas las fichas asociadas están 'En ejecución' (valida trg_validar_ficha_en_ejecucion).
--   * Sin pares duplicados (id_sesion, id_aprendiz).
--   * Aprendiz ID 9 (Juan Díaz): 4 'Ausente' en noviembre 2026 -> Alerta deserción.
--   * Aprendiz ID 11 (Brayan Gutiérrez): 3 'Ausente' en noviembre 2026 -> Alerta deserción.
--   * Aprendiz ID 16 (Cristian Lozano): 3 'Ausente' en noviembre 2026 -> Alerta deserción.
-- ----------------------------------------------------------------------------
INSERT INTO asistencias (id_sesion, id_aprendiz, id_instructor_registro, estado_asistencia, observacion) VALUES
-- Sesión 1 (2026-11-03, Ficha 1) -> IDs 1 a 7
(1, 5, 2, 'Presente', NULL),
(1, 6, 2, 'Presente', NULL),
(1, 7, 2, 'Excusa Justificada', 'Incapacidad médica EPS Sanitas radicada y aprobada'),
(1, 8, 2, 'Retardo', 'Ingreso 20 minutos tarde por falla en transporte público'),
(1, 9, 2, 'Ausente', 'No asistió a la sesión de modelado'),
(1, 11, 2, 'Retardo', 'Llegó 15 minutos después del inicio de la jornada'),
(1, 12, 2, 'Presente', NULL),

-- Sesión 2 (2026-11-05, Ficha 1) -> IDs 8 a 14
(2, 5, 2, 'Presente', NULL),
(2, 6, 2, 'Excusa Justificada', 'Cita odontológica prioritaria soportada'),
(2, 7, 2, 'Presente', NULL),
(2, 8, 2, 'Ausente', 'Falla reportada sin soporte documental válido'),
(2, 9, 2, 'Ausente', 'Segunda inasistencia consecutiva sin justificación'),
(2, 11, 2, 'Ausente', 'Inasistencia sin aviso previo'),
(2, 13, 2, 'Presente', NULL),

-- Sesión 3 (2026-11-10, Ficha 1) -> IDs 15 a 20
(3, 5, 3, 'Presente', NULL),
(3, 8, 3, 'Presente', NULL),
(3, 9, 3, 'Ausente', 'Tercera inasistencia injustificada consecutiva'),
(3, 10, 3, 'Excusa Justificada', 'Permiso por diligencia de renovación de PPT en Migración Colombia'),
(3, 12, 3, 'Ausente', 'Radicó soporte médico pendiente de revisión'),
(3, 13, 3, 'Presente', NULL),

-- Sesión 4 (2026-11-12, Ficha 1) -> IDs 21 a 26
(4, 5, 2, 'Retardo', 'Ingreso a las 07:18 AM'),
(4, 6, 2, 'Presente', NULL),
(4, 9, 2, 'Ausente', 'Cuarta inasistencia acumulada sin soporte'),
(4, 10, 2, 'Presente', NULL),
(4, 11, 2, 'Ausente', 'Segunda inasistencia en el mes sin justificación'),
(4, 12, 2, 'Presente', NULL),

-- Sesión 5 (2026-11-17, Ficha 1) -> IDs 27 a 31
(5, 5, 4, 'Presente', NULL),
(5, 7, 4, 'Presente', NULL),
(5, 9, 4, 'Presente', 'Se reintegra tras llamado de atención preventivo'),
(5, 10, 4, 'Ausente', 'Solicitud de calamidad doméstica en estudio'),
(5, 13, 4, 'Presente', NULL),

-- Sesión 6 (2026-11-19, Ficha 1) -> IDs 32 a 35
(6, 5, 2, 'Presente', NULL),
(6, 6, 2, 'Presente', NULL),
(6, 11, 2, 'Ausente', 'Tercera inasistencia injustificada acumulada'),
(6, 12, 2, 'Excusa Justificada', 'Incapacidad médica de 1 día validada por coordinación'),

-- Sesiones 7, 8, 9 y 10 (Ficha 2) -> IDs 36 a 42
(7, 15, 4, 'Presente', NULL),
(7, 16, 4, 'Ausente', 'No asistió a sesión nocturna'),
(7, 17, 4, 'Excusa Justificada', 'Certificado laboral por turno extraordinario aprobado'),
(8, 16, 4, 'Ausente', 'Segunda inasistencia sin excusa'),
(8, 18, 4, 'Ausente', 'Excusa enviada fuera de plazo reglamentario'),
(9, 16, 2, 'Ausente', 'Tercera inasistencia injustificada en noviembre'),
(10, 19, 4, 'Ausente', 'Incapacidad pendiente de validación por instructor');

-- ----------------------------------------------------------------------------
-- 1.8. Novedades y Excusas (IDs 1 a 10)
-- ----------------------------------------------------------------------------
INSERT INTO novedades_excusa (
    id_asistencia, motivo, soporte_url, fecha_solicitud, fecha_validacion,
    id_validador, estado_validacion
) VALUES
(3, 'Incapacidad médica general por 2 días expedida por EPS Sanitas', '/soportes/2026/11/incapacidad_benavides_001.pdf', '2026-11-04', '2026-11-05', 2, 'Aprobada'),
(9, 'Atención odontológica de urgencia certificada', '/soportes/2026/11/certificado_acosta_002.pdf', '2026-11-06', '2026-11-06', 2, 'Aprobada'),
(11, 'Manifiesta demora en transporte sin soporte documental adjunto', NULL, '2026-11-06', '2026-11-07', 2, 'Rechazada'),
(18, 'Cita programada ante Migración Colombia para trámite de PPT', '/soportes/2026/11/constancia_escalante_004.pdf', '2026-11-10', '2026-11-11', 3, 'Aprobada'),
(19, 'Incapacidad médica por cuadro viral agudo', '/soportes/2026/11/incapacidad_hernandez_005.pdf', '2026-11-11', NULL, NULL, 'Pendiente'),
(30, 'Calamidad doméstica familiar en proceso de verificación', '/soportes/2026/11/soporte_escalante_006.pdf', '2026-11-18', NULL, NULL, 'Pendiente'),
(35, 'Incapacidad médica ambulatoria radicada oportunamente', '/soportes/2026/11/incapacidad_hernandez_007.pdf', '2026-11-20', '2026-11-20', 1, 'Aprobada'),
(38, 'Certificación laboral por contingencia operativa nocturna', '/soportes/2026/11/cert_laboral_morales_008.pdf', '2026-11-05', '2026-11-06', 4, 'Aprobada'),
(40, 'Solicitud extemporánea presentada 8 días después de la sesión', '/soportes/2026/11/excusa_ospina_009.pdf', '2026-11-14', '2026-11-15', 4, 'Rechazada'),
(42, 'Incapacidad médica pendiente de revisión por el instructor', '/soportes/2026/11/incapacidad_velasquez_010.pdf', '2026-11-19', NULL, NULL, 'Pendiente');


-- ============================================================================
-- PARTE 2: SENTENCIAS CRUD DE PRUEBA (INSERT, UPDATE Y DELETE CONTROLADO)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.1. INSERT: Creación de una nueva sesión de formación y registro de asistencia
-- ----------------------------------------------------------------------------
INSERT INTO sesiones_formacion (
    id_ficha, id_instructor, competencia, fecha_sesion, hora_inicio, hora_fin,
    ambiente_formacion, observaciones_sesion
) VALUES (
    1, 2, 'Arquitectura de Software y Patrones de Diseño', '2026-11-24',
    '07:00:00', '13:00:00', 'Ambiente 304 - Software CEET',
    'Sesión práctica de patrones creacionales y estructurales'
);

-- Inserta asistencia sobre la sesión recién creada (ID 11) en ficha 'En ejecución'
INSERT INTO asistencias (
    id_sesion, id_aprendiz, id_instructor_registro, estado_asistencia, observacion
) VALUES (
    LAST_INSERT_ID(), 5, 2, 'Presente', 'Asistencia puntual registrada en prueba CRUD'
);

-- ----------------------------------------------------------------------------
-- 2.2. UPDATE (Caso Obligatorio): Validación de excusa justificada
-- Cambia asistencia ID 19 (Laura Hernández, Sesión 3) de 'Ausente' a
-- 'Excusa Justificada' cumpliendo trg_validar_observacion_update (observación
-- obligatoria no vacía) y aprueba su novedad asociada (ID 5).
-- ----------------------------------------------------------------------------
UPDATE asistencias
   SET estado_asistencia = 'Excusa Justificada',
       id_instructor_registro = 3,
       observacion = 'Excusa médica validada por el instructor: incapacidad EPS verificada el 2026-11-12'
 WHERE id_asistencia = 19
   AND estado_asistencia = 'Ausente';

UPDATE novedades_excusa
   SET estado_validacion = 'Aprobada',
       fecha_validacion = '2026-11-12',
       id_validador = 3
 WHERE id_asistencia = 19
   AND estado_validacion = 'Pendiente';

UPDATE usuarios
   SET estado = 'Retirado'
 WHERE id_usuario = 13
   AND id_rol = 3;
   

-- ----------------------------------------------------------------------------
-- 2.4. DELETE Controlado: Eliminación de registro temporal sin historial
-- Se inserta una sesión preliminar futura sin asistencias asociadas y se elimina
-- de forma controlada para evidenciar DELETE sin vulnerar ON DELETE RESTRICT.
-- ----------------------------------------------------------------------------
INSERT INTO sesiones_formacion (
    id_ficha, id_instructor, competencia, fecha_sesion, hora_inicio, hora_fin,
    ambiente_formacion, observaciones_sesion
) VALUES (
    1, 2, 'Sesión Preliminar Temporal de Prueba', '2026-12-10',
    '07:00:00', '09:00:00', 'Ambiente 304 - Software CEET',
    'Registro temporal creado para prueba controlada de eliminación'
);

DELETE FROM sesiones_formacion
 WHERE competencia = 'Sesión Preliminar Temporal de Prueba'
   AND fecha_sesion = '2026-12-10';


-- ============================================================================
-- PARTE 3: CONSULTAS SELECT OBLIGATORIAS Y AVANZADAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Consulta 1: Listado alfabético de aprendices de la ficha '228118' y su estado
-- Involucra INNER JOIN entre usuarios, fichas y roles.
-- ----------------------------------------------------------------------------
SELECT
    u.id_usuario,
    u.tipo_documento,
    u.numero_documento,
    u.apellidos,
    u.nombres,
    u.correo_institucional,
    r.nombre_rol AS rol,
    f.codigo_ficha,
    f.jornada,
    u.estado AS estado_aprendiz
FROM usuarios u
INNER JOIN fichas f ON u.id_ficha = f.id_ficha
INNER JOIN roles r ON u.id_rol = r.id_rol
WHERE f.codigo_ficha = '228118'
  AND r.nombre_rol = 'Aprendiz'
ORDER BY u.apellidos ASC, u.nombres ASC;

-- ----------------------------------------------------------------------------
-- Consulta 2: Historial detallado de asistencia de un aprendiz específico
-- INNER JOIN de 5 tablas: asistencias, sesiones_formacion, usuarios (aprendiz),
-- usuarios (instructor que registró) y fichas.
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(ap.nombres, ' ', ap.apellidos) AS nombre_aprendiz,
    ap.numero_documento,
    f.codigo_ficha,
    sf.competencia,
    sf.fecha_sesion,
    sf.hora_inicio,
    sf.hora_fin,
    CONCAT(inst.nombres, ' ', inst.apellidos) AS instructor_registro,
    a.estado_asistencia,
    COALESCE(a.observacion, 'Sin observaciones') AS observacion
FROM asistencias a
INNER JOIN sesiones_formacion sf ON a.id_sesion = sf.id_sesion
INNER JOIN usuarios ap ON a.id_aprendiz = ap.id_usuario
INNER JOIN usuarios inst ON a.id_instructor_registro = inst.id_usuario
INNER JOIN fichas f ON sf.id_ficha = f.id_ficha
WHERE ap.id_usuario = 5
ORDER BY sf.fecha_sesion ASC, sf.hora_inicio ASC;

-- ----------------------------------------------------------------------------
-- Consulta 3: Reporte de alertas tempranas de deserción (RF-07)
-- Calcula inasistencias injustificadas ('Ausente') por aprendiz activo en un
-- rango de fechas usando COUNT(), GROUP BY y HAVING COUNT(*) >= 3.
-- ----------------------------------------------------------------------------
SELECT
    ap.id_usuario,
    ap.numero_documento,
    CONCAT(ap.apellidos, ', ', ap.nombres) AS aprendiz,
    f.codigo_ficha,
    ap.estado AS estado_academico,
    COUNT(a.id_asistencia) AS total_inasistencias_injustificadas,
    'ALERTA TEMPRANA DE DESERCIÓN (3+ FALLAS)' AS nivel_alerta
FROM asistencias a
INNER JOIN sesiones_formacion sf ON a.id_sesion = sf.id_sesion
INNER JOIN usuarios ap ON a.id_aprendiz = ap.id_usuario
INNER JOIN fichas f ON ap.id_ficha = f.id_ficha
WHERE a.estado_asistencia = 'Ausente'
  AND ap.estado = 'Activo'
  AND sf.fecha_sesion BETWEEN '2026-11-01' AND '2026-11-30'
GROUP BY
    ap.id_usuario,
    ap.numero_documento,
    ap.apellidos,
    ap.nombres,
    f.codigo_ficha,
    ap.estado
HAVING COUNT(a.id_asistencia) >= 3
ORDER BY total_inasistencias_injustificadas DESC, ap.apellidos ASC;

-- ----------------------------------------------------------------------------
-- Consulta 4: Auditoría de inasistencias y excusas mediante LEFT JOIN
-- Muestra todas las asistencias en estado 'Ausente' o 'Excusa Justificada'
-- indicando si cuentan o no con novedad radicada en novedades_excusa.
-- ----------------------------------------------------------------------------
SELECT
    a.id_asistencia,
    sf.fecha_sesion,
    f.codigo_ficha,
    CONCAT(ap.nombres, ' ', ap.apellidos) AS aprendiz,
    a.estado_asistencia,
    a.observacion,
    CASE
        WHEN ne.id_novedad IS NOT NULL THEN 'Con novedad registrada'
        ELSE 'Sin novedad / Sin soporte'
    END AS estado_tramite_excusa,
    ne.id_novedad,
    ne.motivo,
    ne.estado_validacion,
    ne.fecha_solicitud,
    ne.fecha_validacion
FROM asistencias a
INNER JOIN sesiones_formacion sf ON a.id_sesion = sf.id_sesion
INNER JOIN fichas f ON sf.id_ficha = f.id_ficha
INNER JOIN usuarios ap ON a.id_aprendiz = ap.id_usuario
LEFT JOIN novedades_excusa ne ON a.id_asistencia = ne.id_asistencia
WHERE a.estado_asistencia IN ('Ausente', 'Excusa Justificada')
ORDER BY sf.fecha_sesion DESC, f.codigo_ficha ASC, ap.apellidos ASC;


USE bd_control_asistencia;

SELECT 'roles' AS tabla, COUNT(*) AS total_registros FROM roles
UNION ALL
SELECT 'programas_formacion', COUNT(*) FROM programas_formacion
UNION ALL
SELECT 'fichas', COUNT(*) FROM fichas
UNION ALL
SELECT 'usuarios', COUNT(*) FROM usuarios
UNION ALL
SELECT 'instructor_ficha', COUNT(*) FROM instructor_ficha
UNION ALL
SELECT 'sesiones_formacion', COUNT(*) FROM sesiones_formacion
UNION ALL
SELECT 'asistencias', COUNT(*) FROM asistencias
UNION ALL
SELECT 'novedades_excusa', COUNT(*) FROM novedades_excusa;

-- ============================================================================
-- FIN DEL SCRIPT DML: 02_datos_y_consultas_dml.sql
-- ============================================================================