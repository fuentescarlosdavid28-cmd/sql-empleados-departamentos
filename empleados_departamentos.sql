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
