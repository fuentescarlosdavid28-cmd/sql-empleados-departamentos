DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Shippings;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Departamentos;

CREATE TABLE IF NOT EXISTS Departamentos (
  DeptID INT NOT NULL,
  NombreDepto VARCHAR(50) NOT NULL,
  Ubicacion VARCHAR(50) NOT NULL DEFAULT 'Bogotá',
  CONSTRAINT pk_departamentos PRIMARY KEY (DeptID),
  CONSTRAINT uq_nombre_depto UNIQUE (NombreDepto),
  CONSTRAINT chk_deptid_positivo CHECK (DeptID > 0),
  CONSTRAINT chk_nombre_depto_no_vacio CHECK (CHAR_LENGTH(TRIM(NombreDepto)) > 0),
  CONSTRAINT chk_ubicacion_no_vacia CHECK (CHAR_LENGTH(TRIM(Ubicacion)) > 0)
);

CREATE TABLE IF NOT EXISTS Empleados (
  EmptID INT NOT NULL,
  Nombre VARCHAR(50) NOT NULL,
  Apellido VARCHAR(50) NOT NULL,
  Edad INT NOT NULL,
  Salario DECIMAL(10,2) NOT NULL DEFAULT 1423500,
  DeptID INT NOT NULL,
  CONSTRAINT pk_empleados PRIMARY KEY (EmptID),
  CONSTRAINT chk_emptid_positivo CHECK (EmptID > 0),
  CONSTRAINT chk_edad CHECK (Edad BETWEEN 18 AND 70),
  CONSTRAINT chk_salario CHECK (Salario > 0),
  CONSTRAINT chk_nombre_no_vacio CHECK (CHAR_LENGTH(TRIM(Nombre)) > 0),
  CONSTRAINT chk_apellido_no_vacio CHECK (CHAR_LENGTH(TRIM(Apellido)) > 0),
  CONSTRAINT uq_empleado_nombre_apellido UNIQUE (Nombre, Apellido),
  CONSTRAINT fk_empleados_departamentos FOREIGN KEY (DeptID)
    REFERENCES Departamentos(DeptID)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

CREATE INDEX idx_apellido_empleado ON Empleados (Apellido);

INSERT INTO Departamentos (DeptID, NombreDepto, Ubicacion) VALUES
(1, 'Desarrollo', 'Bogotá'),
(2, 'Talento Humano', 'Medellín'),
(3, 'Contabilidad', 'Cali'),
(4, 'Producción', 'Bucaramanga'),
(5, 'Comercial', 'Santa Marta'),
(6, 'Publicidad', 'Ibagué'),
(7, 'Distribución', 'Villavicencio'),
(8, 'Jurídica', 'Popayán'),
(9, 'Atención al Cliente', 'Neiva'),
(10, 'Abastecimiento', 'Tunja');

INSERT INTO Empleados (EmptID, Nombre, Apellido, Edad, Salario, DeptID) VALUES
(1, 'Santiago', 'Ramirez', 30, 3900000, 1),
(2, 'Isabella', 'Torres', 27, 3100000, 2),
(3, 'Sebastian', 'Vargas', 33, 4500000, 3),
(4, 'Mariana', 'Salazar', 22, 2400000, 4),
(5, 'Felipe', 'Moreno', 45, 6800000, 5),
(6, 'Daniela', 'Cardenas', 29, 3300000, 6),
(7, 'Nicolas', 'Guerrero', 36, 5200000, 7),
(8, 'Paula', 'Jimenez', 25, 2950000, 8),
(9, 'Alejandro', 'Suarez', 39, 5700000, 9),
(10, 'Gabriela', 'Navarro', 31, 2800000, 10);

SELECT * FROM Empleados WHERE Apellido = 'Vargas';

SELECT * FROM Empleados WHERE Edad BETWEEN 25 AND 35;

SELECT * FROM Empleados WHERE Edad > 30 AND Salario > 3000000;
