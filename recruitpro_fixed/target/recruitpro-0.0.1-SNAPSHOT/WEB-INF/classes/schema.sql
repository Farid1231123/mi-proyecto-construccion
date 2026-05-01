-- RecruitPro - Schema compatible con H2 (en memoria)
-- DROP + CREATE para evitar errores en reinicios

DROP TABLE IF EXISTS entrevista;
DROP TABLE IF EXISTS examen;
DROP TABLE IF EXISTS postulante;
DROP TABLE IF EXISTS convocatoria;
DROP TABLE IF EXISTS categoria;

CREATE TABLE categoria (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE convocatoria (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    puesto       VARCHAR(200) NOT NULL,
    empresa      VARCHAR(200) NOT NULL,
    id_categoria INT         NOT NULL,
    modalidad    VARCHAR(50) NOT NULL,
    fecha_cierre DATE        NOT NULL,
    vacantes     INT         NOT NULL,
    descripcion  VARCHAR(500),
    estado       VARCHAR(30) NOT NULL DEFAULT 'Activa',
    CONSTRAINT fk_convocatoria_categoria FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);

CREATE TABLE postulante (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    nombres           VARCHAR(100) NOT NULL,
    apellidos         VARCHAR(100) NOT NULL,
    dni               VARCHAR(8)  NOT NULL UNIQUE,
    correo            VARCHAR(150) NOT NULL,
    telefono          VARCHAR(20),
    id_convocatoria   INT         NOT NULL,
    nivel_experiencia VARCHAR(50) NOT NULL,
    resumen           VARCHAR(500),
    estado            VARCHAR(30) NOT NULL DEFAULT 'Registrado',
    CONSTRAINT fk_postulante_convocatoria FOREIGN KEY (id_convocatoria) REFERENCES convocatoria(id)
);

CREATE TABLE examen (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    id_postulante INT         NOT NULL,
    tipo          VARCHAR(30) NOT NULL,
    fecha         DATE        NOT NULL,
    puntaje       INT,
    resultado     VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    evaluador     VARCHAR(100),
    observaciones VARCHAR(500),
    CONSTRAINT fk_examen_postulante FOREIGN KEY (id_postulante) REFERENCES postulante(id)
);

CREATE TABLE entrevista (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    id_postulante   INT          NOT NULL,
    id_convocatoria INT          NOT NULL,
    entrevistador   VARCHAR(100) NOT NULL,
    modalidad       VARCHAR(30)  NOT NULL,
    fecha           DATE         NOT NULL,
    hora            TIME         NOT NULL,
    estado          VARCHAR(30)  NOT NULL DEFAULT 'Pendiente',
    resultado       VARCHAR(30),
    observaciones   VARCHAR(500),
    CONSTRAINT fk_entrevista_postulante   FOREIGN KEY (id_postulante)   REFERENCES postulante(id),
    CONSTRAINT fk_entrevista_convocatoria FOREIGN KEY (id_convocatoria) REFERENCES convocatoria(id)
);
