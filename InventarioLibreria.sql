CREATE DATABASE InventarioLibreria;
GO

USE InventarioLibreria;
GO

CREATE TABLE Autores (
    IdAutor INT IDENTITY(1,1) PRIMARY KEY,
    NombreAutor VARCHAR(100) NOT NULL
);

CREATE TABLE Libros (
    IdLibro INT IDENTITY(1,1) PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    IdAutor INT,
    FOREIGN KEY (IdAutor) REFERENCES Autores(IdAutor)
);

CREATE TABLE Inventario (
    IdInventario INT IDENTITY(1,1) PRIMARY KEY,
    IdLibro INT,
    Cantidad INT NOT NULL,
    FOREIGN KEY (IdLibro) REFERENCES Libros(IdLibro)
);
GO

CREATE PROCEDURE InsertarAutor
    @NombreAutor VARCHAR(100)
AS
BEGIN
    INSERT INTO Autores(NombreAutor)
    VALUES(@NombreAutor);
END;
GO

CREATE PROCEDURE InsertarLibro
    @Titulo VARCHAR(150),
    @IdAutor INT
AS
BEGIN
    INSERT INTO Libros(Titulo, IdAutor)
    VALUES(@Titulo, @IdAutor);
END;
GO

CREATE PROCEDURE InsertarInventario
    @IdLibro INT,
    @Cantidad INT
AS
BEGIN
    INSERT INTO Inventario(IdLibro, Cantidad)
    VALUES(@IdLibro, @Cantidad);
END;
GO

CREATE PROCEDURE SeleccionarInventario
AS
BEGIN
    SELECT
        L.IdLibro,
        L.Titulo,
        A.NombreAutor,
        I.Cantidad
    FROM Libros L
    INNER JOIN Autores A ON L.IdAutor = A.IdAutor
    INNER JOIN Inventario I ON L.IdLibro = I.IdLibro;
END;
GO

CREATE PROCEDURE EliminarLibro
    @IdLibro INT
AS
BEGIN
    DELETE FROM Inventario
    WHERE IdLibro = @IdLibro;

    DELETE FROM Libros
    WHERE IdLibro = @IdLibro;
END;
GO