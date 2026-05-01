INSERT INTO categoria (nombre) VALUES ('Tecnología');
INSERT INTO categoria (nombre) VALUES ('Datos');
INSERT INTO categoria (nombre) VALUES ('RRHH');
INSERT INTO categoria (nombre) VALUES ('Diseño');

INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, fecha_cierre, vacantes, descripcion, estado)
VALUES ('Desarrollador Backend Java', 'TechSolutions S.A.C.', 1, 'Presencial', '2026-03-30', 2, 'Desarrollo de microservicios con Spring Boot y PostgreSQL.', 'Activa');

INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, fecha_cierre, vacantes, descripcion, estado)
VALUES ('Analista de Datos', 'DataInsight Perú', 2, 'Híbrido', '2026-04-01', 1, 'Análisis y visualización de datos con Python y Power BI.', 'Activa');

INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, fecha_cierre, vacantes, descripcion, estado)
VALUES ('Asistente de Recursos Humanos', 'GrupoPeople', 3, 'Presencial', '2026-04-05', 1, 'Apoyo en procesos de selección y bienestar del personal.', 'Activa');

INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, fecha_cierre, vacantes, descripcion, estado)
VALUES ('Diseñador UX/UI', 'CreativaDigital', 4, 'Remoto', '2026-04-10', 1, 'Diseño de interfaces para aplicaciones web y móviles.', 'Por abrir');

INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, fecha_cierre, vacantes, descripcion, estado)
VALUES ('Scrum Master Junior', 'AgileTeam SAC', 1, 'Híbrido', '2026-04-15', 1, 'Facilitación de equipos ágiles bajo marco Scrum.', 'Activa');

INSERT INTO postulante (nombres, apellidos, dni, correo, telefono, id_convocatoria, nivel_experiencia, resumen, estado)
VALUES ('Carlos', 'Quispe Ramos', '45123890', 'carlos.quispe@email.com', '+51 987654321', 1, 'Junior (0–2 años)', 'Desarrollador con experiencia en Java SE y proyectos académicos.', 'En exámenes');

INSERT INTO postulante (nombres, apellidos, dni, correo, telefono, id_convocatoria, nivel_experiencia, resumen, estado)
VALUES ('María', 'López Huanca', '47892341', 'maria.lopez@email.com', '+51 965432187', 2, 'Con experiencia (2+ años)', 'Analista con manejo de Python, SQL y herramientas BI.', 'En entrevista');

INSERT INTO postulante (nombres, apellidos, dni, correo, telefono, id_convocatoria, nivel_experiencia, resumen, estado)
VALUES ('José', 'Flores Mamani', '48001234', 'jose.flores@email.com', '+51 912345678', 3, 'Sin experiencia', 'Recién egresado de Administración con motivación en RRHH.', 'Registrado');

INSERT INTO postulante (nombres, apellidos, dni, correo, telefono, id_convocatoria, nivel_experiencia, resumen, estado)
VALUES ('Ana', 'Gutierrez Cruz', '46778932', 'ana.gutierrez@email.com', '+51 934567890', 4, 'Junior (0–2 años)', 'Diseñadora con portafolio en Figma y Adobe XD.', 'Rechazado');

INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, evaluador, observaciones)
VALUES (1, 'Examen Técnico', '2026-03-20', 78, 'Aprobado', 'Ing. Rodríguez', 'Buen dominio de estructuras de datos.');

INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, evaluador, observaciones)
VALUES (3, 'Examen Técnico', '2026-03-21', 45, 'Desaprobado', 'Lic. Torres', 'No alcanzó el puntaje mínimo de 60.');

INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, evaluador, observaciones)
VALUES (2, 'Examen Técnico', '2026-03-22', 92, 'Aprobado', 'Ing. Rodríguez', 'Excelente manejo de SQL y Python.');

INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, evaluador, observaciones)
VALUES (1, 'Prueba Psicológica', '2026-03-24', NULL, 'Apto', 'Psic. Vargas', 'Liderazgo positivo, trabajo en equipo.');

INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, evaluador, observaciones)
VALUES (2, 'Prueba Psicológica', '2026-03-25', NULL, 'Apto', 'Psic. Vargas', 'Alta tolerancia al estrés.');

INSERT INTO entrevista (id_postulante, id_convocatoria, entrevistador, modalidad, fecha, hora, estado, resultado, observaciones)
VALUES (1, 1, 'Luis Mendoza', 'Presencial', '2026-03-26', '10:00:00', 'Pendiente', NULL, 'Revisar experiencia con microservicios.');

INSERT INTO entrevista (id_postulante, id_convocatoria, entrevistador, modalidad, fecha, hora, estado, resultado, observaciones)
VALUES (2, 2, 'Rosa Villanueva', 'Virtual', '2026-03-27', '15:00:00', 'Realizada', 'Aprobado – Contratar', 'Candidata sobresaliente, perfil exacto al requerido.');
