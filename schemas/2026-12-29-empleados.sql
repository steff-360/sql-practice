-- Schema: Recursos Humanos con jerarquia de reportes
CREATE TABLE departamentos (
    id      SERIAL PRIMARY KEY,
    nombre  VARCHAR(80) NOT NULL,
    piso    INT
);

CREATE TABLE empleados (
    id            SERIAL PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    cargo         VARCHAR(80),
    salario       NUMERIC(12,2),
    depto_id      INT REFERENCES departamentos(id),
    jefe_id       INT REFERENCES empleados(id),  -- autorreferencia
    fecha_ingreso DATE DEFAULT CURRENT_DATE,
    activo        BOOLEAN DEFAULT TRUE
);

INSERT INTO departamentos (nombre, piso) VALUES ('Desarrollo', 2), ('QA', 2), ('Administracion', 1);
INSERT INTO empleados (nombre, email, cargo, salario, depto_id) VALUES
  ('Stefani Sanchez', 'stefani@empresa.com', 'Full Stack Developer', 4500000, 1);
