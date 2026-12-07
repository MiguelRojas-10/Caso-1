-- ============================================================================
-- SISTEMA DE CONTROL DE ASISTENCIA DE APRENDICES (SICA-ADSO)
-- Centro de Electricidad, Electrónica y Telecomunicaciones (CEET) - SENA
-- Programa: Tecnólogo en Análisis y Desarrollo de Software (ADSO) - Ficha 3388486
-- Archivo: 03_seguridad_roles.sql
-- Motor objetivo: MySQL 8.0+ (Control de Acceso Basado en Roles - RNF-01)
-- ============================================================================

USE bd_control_asistencia;

-- ============================================================================
-- 1. CREACIÓN DE USUARIOS DE APLICACIÓN POR PERFIL (IDEMPOTENTE)
-- ============================================================================

DROP USER IF EXISTS
    'admin_sica'@'localhost',
    'instructor_sica'@'localhost',
    'aprendiz_sica'@'localhost';

-- Usuario con perfil Administrador (Coordinación Académica / Apoyo CEET)
CREATE USER 'admin_sica'@'localhost'
    IDENTIFIED BY 'AdminSica2026#CEET';

-- Usuario con perfil Instructor (Docente técnico o transversal CEET)
CREATE USER 'instructor_sica'@'localhost'
    IDENTIFIED BY 'InstSica2026#CEET';

-- Usuario con perfil Aprendiz (Estudiante matriculado en formación)
CREATE USER 'aprendiz_sica'@'localhost'
    IDENTIFIED BY 'AprenSica2026#CEET';


-- ============================================================================
-- 2. ASIGNACIÓN GRANULAR DE PRIVILEGIOS (PRINCIPIO DE MÍNIMO PRIVILEGIO)
-- Nota: Ningún rol recibe privilegio DELETE para garantizar RN-04 (borrado lógico).
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.1. Privilegios para 'admin_sica'@'localhost' (Administrador)
-- Gestión administrativa completa (SELECT, INSERT, UPDATE) sin borrado físico.
-- ----------------------------------------------------------------------------
GRANT SELECT ON bd_control_asistencia.roles TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.programas_formacion TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.fichas TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.usuarios TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.instructor_ficha TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.sesiones_formacion TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.asistencias TO 'admin_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.novedades_excusa TO 'admin_sica'@'localhost';

-- ----------------------------------------------------------------------------
-- 2.2. Privilegios para 'instructor_sica'@'localhost' (Instructor)
-- Consulta catálogos, fichas y aprendices; crea/edita sesiones, asistencias
-- y validación de excusas.
-- ----------------------------------------------------------------------------
GRANT SELECT ON bd_control_asistencia.roles TO 'instructor_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.programas_formacion TO 'instructor_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.fichas TO 'instructor_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.usuarios TO 'instructor_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.instructor_ficha TO 'instructor_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.sesiones_formacion TO 'instructor_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.asistencias TO 'instructor_sica'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bd_control_asistencia.novedades_excusa TO 'instructor_sica'@'localhost';

-- ----------------------------------------------------------------------------
-- 2.3. Privilegios para 'aprendiz_sica'@'localhost' (Aprendiz)
-- Estricto modo solo lectura sobre asistencias, sesiones, fichas, programas
-- y usuarios; permite radicar solicitudes de excusa (INSERT) sin aprobarlas.
-- ----------------------------------------------------------------------------
GRANT SELECT ON bd_control_asistencia.programas_formacion TO 'aprendiz_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.fichas TO 'aprendiz_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.usuarios TO 'aprendiz_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.sesiones_formacion TO 'aprendiz_sica'@'localhost';
GRANT SELECT ON bd_control_asistencia.asistencias TO 'aprendiz_sica'@'localhost';
GRANT SELECT, INSERT ON bd_control_asistencia.novedades_excusa TO 'aprendiz_sica'@'localhost';


-- ============================================================================
-- 3. APLICACIÓN Y VERIFICACIÓN DE PRIVILEGIOS (EVIDENCIA DE AUDITORÍA)
-- ============================================================================

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'admin_sica'@'localhost';
SHOW GRANTS FOR 'instructor_sica'@'localhost';
SHOW GRANTS FOR 'aprendiz_sica'@'localhost';

-- ============================================================================
-- FIN DEL SCRIPT DE SEGURIDAD: 03_seguridad_roles.sql
-- ============================================================================