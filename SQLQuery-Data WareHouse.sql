CREATE DATABASE DW_Ventas;

USE DW_Ventas;



CREATE TABLE DimTiempo (
    IdTiempo INT PRIMARY KEY,
    Fecha DATE,
    Dia INT,
    Mes INT,
    NombreMes VARCHAR(20),
    Trimestre INT,
    Anio INT
);

CREATE TABLE DimCliente (
    IdCliente INT PRIMARY KEY,
    Nombre VARCHAR(100),
    Apellido VARCHAR(100),
    Email VARCHAR(150),
    Ciudad VARCHAR(100),
    Pais VARCHAR(100)
);

CREATE TABLE DimCategoria (
    IdCategoria INT PRIMARY KEY,
    NombreCategoria VARCHAR(100)
);

CREATE TABLE DimProducto (
    IdProducto INT PRIMARY KEY,
    NombreProducto VARCHAR(150),
    PrecioBase DECIMAL(18,2),
    IdCategoria INT,
    FOREIGN KEY (IdCategoria) REFERENCES DimCategoria(IdCategoria)
);

CREATE TABLE DimUbicacion (
    IdUbicacion INT PRIMARY KEY,
    Ciudad VARCHAR(100),
    Pais VARCHAR(100)
);

CREATE TABLE DimEstado (
    IdEstado INT PRIMARY KEY,
    Descripcion VARCHAR(100)
);



CREATE TABLE FactVentas (
    IdVentaFact INT IDENTITY(1,1) PRIMARY KEY,
    IdTiempo INT,
    IdCliente INT,
    IdProducto INT,
    IdCategoria INT,
    IdUbicacion INT,
    IdEstado INT,
    Cantidad INT,
    PrecioUnitario DECIMAL(18,2),
    TotalLinea DECIMAL(18,2),
    TotalVenta DECIMAL(18,2),

    FOREIGN KEY (IdTiempo) REFERENCES DimTiempo(IdTiempo),
    FOREIGN KEY (IdCliente) REFERENCES DimCliente(IdCliente),
    FOREIGN KEY (IdProducto) REFERENCES DimProducto(IdProducto),
    FOREIGN KEY (IdCategoria) REFERENCES DimCategoria(IdCategoria),
    FOREIGN KEY (IdUbicacion) REFERENCES DimUbicacion(IdUbicacion),
    FOREIGN KEY (IdEstado) REFERENCES DimEstado(IdEstado)
);