-- ======================================================
--      BASE DE DATOS HOSPITAL_DWH - DATA WAREHOUSE
-- ======================================================
CREATE DATABASE Hospital_DWH;
GO
USE Hospital_DWH;
GO

----------------------------------------------------------
-- TABLAS DE DIMENSIONES
----------------------------------------------------------
CREATE TABLE DimFecha (
    FechaKey INT PRIMARY KEY,        
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Mes INT NOT NULL,
    NombreMes VARCHAR(20) NOT NULL,
    Dia INT NOT NULL,
    NombreDia VARCHAR(20) NOT NULL,
    Trimestre INT NOT NULL,
    SemanaAnio INT NOT NULL,
    EsFinDeSemana BIT NOT NULL
);

CREATE TABLE DimCategoria (
    DimCategoriaSK INT IDENTITY(1,1) PRIMARY KEY,
    CategoriaNK INT,                  
    Nombre VARCHAR(150),
    Descripcion VARCHAR(255),
    StartDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE DimMedicamento (
    DimMedicamentoSK INT IDENTITY(1,1) PRIMARY KEY,
    MedicamentoNK INT,
    Nombre VARCHAR(150),
    Descripcion VARCHAR(255),
    FechaVencimiento DATE,
    Lote VARCHAR(50),
    PrecioActual DECIMAL(10,2),
    DimCategoriaSK INT,
    StartDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (DimCategoriaSK) REFERENCES DimCategoria(DimCategoriaSK)
);

CREATE TABLE DimProveedor (
    DimProveedorSK INT IDENTITY(1,1) PRIMARY KEY,
    ProveedorNK INT,
    Nombre VARCHAR(150),
    RUC CHAR(11),
    Telefono VARCHAR(20),
    Direccion VARCHAR(255),
    Correo VARCHAR(150),
    StartDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE DimAlmacen (
    DimAlmacenSK INT IDENTITY(1,1) PRIMARY KEY,
    AlmacenNK INT,
    Nombre VARCHAR(100),
    Ubicacion VARCHAR(255),
    Capacidad INT,
    Responsable VARCHAR(150),
    StartDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE DimArea (
    DimAreaSK INT IDENTITY(1,1) PRIMARY KEY,
    AreaNK INT,
    Nombre VARCHAR(150),
    Piso INT,
    StartDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE DimJefeArea (
    DimJefeAreaSK INT IDENTITY(1,1) PRIMARY KEY,
    JefeAreaNK INT,
    Nombre VARCHAR(150),
    DNI CHAR(8),
    Telefono VARCHAR(20),
    Turno VARCHAR(50),
    Cargo VARCHAR(100),
    StartDate DATETIME DEFAULT GETDATE()
);

----------------------------------------------------------
-- TABLAS DE HECHOS
----------------------------------------------------------

-- EVENTO
CREATE TABLE FactCompraMedicamento (
    FactCompraSK INT IDENTITY(1,1) PRIMARY KEY,
    FechaKey INT NOT NULL,
    DimMedicamentoSK INT NOT NULL,
    DimProveedorSK INT,
    DimAreaSK INT,
    DimJefeAreaSK INT,
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    Subtotal DECIMAL(12,2) NOT NULL,
    FechaCarga DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (FechaKey) REFERENCES DimFecha(FechaKey),
    FOREIGN KEY (DimMedicamentoSK) REFERENCES DimMedicamento(DimMedicamentoSK),
    FOREIGN KEY (DimProveedorSK) REFERENCES DimProveedor(DimProveedorSK),
    FOREIGN KEY (DimAreaSK) REFERENCES DimArea(DimAreaSK),
    FOREIGN KEY (DimJefeAreaSK) REFERENCES DimJefeArea(DimJefeAreaSK)
);

-- SNAPSHOT DIARIO
CREATE TABLE FactInventario (
    FactInventarioSK INT IDENTITY(1,1) PRIMARY KEY,
    FechaKey INT NOT NULL,
    DimMedicamentoSK INT NOT NULL,
    DimAlmacenSK INT,
    Stock INT NOT NULL,
    ValorInventario DECIMAL(18,2) NOT NULL,
    FechaCarga DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (FechaKey) REFERENCES DimFecha(FechaKey),
    FOREIGN KEY (DimMedicamentoSK) REFERENCES DimMedicamento(DimMedicamentoSK),
    FOREIGN KEY (DimAlmacenSK) REFERENCES DimAlmacen(DimAlmacenSK)
);
