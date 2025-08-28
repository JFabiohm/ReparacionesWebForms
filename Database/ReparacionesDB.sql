-- Database and tables
IF DB_ID('ReparacionesDB') IS NULL CREATE DATABASE ReparacionesDB;
GO
USE ReparacionesDB;
GO

IF OBJECT_ID('Usuarios','U') IS NOT NULL DROP TABLE Usuarios;
CREATE TABLE Usuarios (
  UsuarioID INT IDENTITY PRIMARY KEY,
  Nombre NVARCHAR(150) NOT NULL,
  CorreoElectronico NVARCHAR(150) NOT NULL UNIQUE,
  Telefono NVARCHAR(25) NULL,
  FechaRegistro DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

IF OBJECT_ID('Tecnicos','U') IS NOT NULL DROP TABLE Tecnicos;
CREATE TABLE Tecnicos (
  TecnicoID INT IDENTITY PRIMARY KEY,
  Nombre NVARCHAR(150) NOT NULL,
  Especialidad NVARCHAR(120) NULL,
  Activo BIT NOT NULL DEFAULT 1
);

IF OBJECT_ID('Equipos','U') IS NOT NULL DROP TABLE Equipos;
CREATE TABLE Equipos (
  EquipoID INT IDENTITY PRIMARY KEY,
  TipoEquipo NVARCHAR(120) NOT NULL,
  Modelo NVARCHAR(120) NULL,
  UsuarioID INT NOT NULL
);
ALTER TABLE Equipos ADD CONSTRAINT FK_Equipos_Usuarios FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID) ON DELETE CASCADE;

IF OBJECT_ID('Reparaciones','U') IS NOT NULL DROP TABLE Reparaciones;
CREATE TABLE Reparaciones (
  ReparacionID INT IDENTITY PRIMARY KEY,
  EquipoID INT NOT NULL,
  FechaSolicitud DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
  Estado NVARCHAR(30) NOT NULL DEFAULT N'Pendiente'
);
ALTER TABLE Reparaciones ADD CONSTRAINT FK_Reparaciones_Equipos FOREIGN KEY (EquipoID) REFERENCES Equipos(EquipoID) ON DELETE CASCADE;

IF OBJECT_ID('Asignaciones','U') IS NOT NULL DROP TABLE Asignaciones;
CREATE TABLE Asignaciones (
  AsignacionID INT IDENTITY PRIMARY KEY,
  ReparacionID INT NOT NULL,
  TecnicoID INT NOT NULL,
  FechaAsignacion DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
  CONSTRAINT UQ_Asig UNIQUE (ReparacionID,TecnicoID)
);
ALTER TABLE Asignaciones ADD CONSTRAINT FK_Asig_Repar FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID) ON DELETE CASCADE;
ALTER TABLE Asignaciones ADD CONSTRAINT FK_Asig_Tec FOREIGN KEY (TecnicoID) REFERENCES Tecnicos(TecnicoID);

IF OBJECT_ID('DetallesReparacion','U') IS NOT NULL DROP TABLE DetallesReparacion;
CREATE TABLE DetallesReparacion (
  DetalleID INT IDENTITY PRIMARY KEY,
  ReparacionID INT NOT NULL,
  Descripcion NVARCHAR(500) NOT NULL,
  FechaInicio DATETIME2 NULL,
  FechaFin DATETIME2 NULL
);
ALTER TABLE DetallesReparacion ADD CONSTRAINT FK_DetRep_Repar FOREIGN KEY (ReparacionID) REFERENCES Reparaciones(ReparacionID) ON DELETE CASCADE;

-- Stored Procedures (simple signature pattern compatible with generated pages)
-- USUARIOS
IF OBJECT_ID('usp_Usuarios_Listar','P') IS NOT NULL DROP PROC usp_Usuarios_Listar;
GO
CREATE PROC usp_Usuarios_Listar AS SELECT UsuarioID,Nombre,CorreoElectronico,Telefono FROM Usuarios ORDER BY UsuarioID DESC;
GO
IF OBJECT_ID('usp_Usuarios_Crear','P') IS NOT NULL DROP PROC usp_Usuarios_Crear;
GO
CREATE PROC usp_Usuarios_Crear @Nombre NVARCHAR(150), @CorreoElectronico NVARCHAR(150), @Telefono NVARCHAR(25)=NULL AS
BEGIN INSERT INTO Usuarios(Nombre,CorreoElectronico,Telefono) VALUES (@Nombre,@CorreoElectronico,@Telefono); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_Usuarios_Actualizar','P') IS NOT NULL DROP PROC usp_Usuarios_Actualizar;
GO
CREATE PROC usp_Usuarios_Actualizar @Id INT, @F1 NVARCHAR(150), @F2 NVARCHAR(150), @F3 NVARCHAR(25)=NULL AS
BEGIN UPDATE Usuarios SET Nombre=@F1, CorreoElectronico=@F2, Telefono=@F3 WHERE UsuarioID=@Id; END
GO
IF OBJECT_ID('usp_Usuarios_Eliminar','P') IS NOT NULL DROP PROC usp_Usuarios_Eliminar;
GO
CREATE PROC usp_Usuarios_Eliminar @Id INT AS BEGIN DELETE FROM Usuarios WHERE UsuarioID=@Id; END
GO

-- TECNICOS
IF OBJECT_ID('usp_Tecnicos_Listar','P') IS NOT NULL DROP PROC usp_Tecnicos_Listar;
GO
CREATE PROC usp_Tecnicos_Listar AS SELECT TecnicoID,Nombre,Especialidad,Activo FROM Tecnicos ORDER BY TecnicoID DESC;
GO
IF OBJECT_ID('usp_Tecnicos_Crear','P') IS NOT NULL DROP PROC usp_Tecnicos_Crear;
GO
CREATE PROC usp_Tecnicos_Crear @Nombre NVARCHAR(150), @Especialidad NVARCHAR(120)=NULL AS
BEGIN INSERT INTO Tecnicos(Nombre,Especialidad) VALUES (@Nombre,@Especialidad); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_Tecnicos_Actualizar','P') IS NOT NULL DROP PROC usp_Tecnicos_Actualizar;
GO
CREATE PROC usp_Tecnicos_Actualizar @Id INT, @F1 NVARCHAR(150), @F2 NVARCHAR(120), @F3 BIT=NULL AS
BEGIN UPDATE Tecnicos SET Nombre=@F1, Especialidad=@F2, Activo=ISNULL(@F3,Activo) WHERE TecnicoID=@Id; END
GO
IF OBJECT_ID('usp_Tecnicos_Eliminar','P') IS NOT NULL DROP PROC usp_Tecnicos_Eliminar;
GO
CREATE PROC usp_Tecnicos_Eliminar @Id INT AS BEGIN DELETE FROM Tecnicos WHERE TecnicoID=@Id; END
GO

-- EQUIPOS
IF OBJECT_ID('usp_Equipos_Listar','P') IS NOT NULL DROP PROC usp_Equipos_Listar;
GO
CREATE PROC usp_Equipos_Listar AS
SELECT EquipoID,TipoEquipo,Modelo,UsuarioID FROM Equipos ORDER BY EquipoID DESC;
GO
IF OBJECT_ID('usp_Equipos_Crear','P') IS NOT NULL DROP PROC usp_Equipos_Crear;
GO
CREATE PROC usp_Equipos_Crear @TipoEquipo NVARCHAR(120), @Modelo NVARCHAR(120)=NULL, @UsuarioID INT AS
BEGIN INSERT INTO Equipos(TipoEquipo,Modelo,UsuarioID) VALUES (@TipoEquipo,@Modelo,@UsuarioID); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_Equipos_Actualizar','P') IS NOT NULL DROP PROC usp_Equipos_Actualizar;
GO
CREATE PROC usp_Equipos_Actualizar @Id INT, @F1 NVARCHAR(120), @F2 NVARCHAR(120), @F3 INT AS
BEGIN UPDATE Equipos SET TipoEquipo=@F1, Modelo=@F2, UsuarioID=@F3 WHERE EquipoID=@Id; END
GO
IF OBJECT_ID('usp_Equipos_Eliminar','P') IS NOT NULL DROP PROC usp_Equipos_Eliminar;
GO
CREATE PROC usp_Equipos_Eliminar @Id INT AS BEGIN DELETE FROM Equipos WHERE EquipoID=@Id; END
GO

-- REPARACIONES
IF OBJECT_ID('usp_Reparaciones_Listar','P') IS NOT NULL DROP PROC usp_Reparaciones_Listar;
GO
CREATE PROC usp_Reparaciones_Listar AS
SELECT ReparacionID,EquipoID,FechaSolicitud,Estado FROM Reparaciones ORDER BY ReparacionID DESC;
GO
IF OBJECT_ID('usp_Reparaciones_Crear','P') IS NOT NULL DROP PROC usp_Reparaciones_Crear;
GO
CREATE PROC usp_Reparaciones_Crear @EquipoID INT, @Estado NVARCHAR(30)=N'Pendiente' AS
BEGIN INSERT INTO Reparaciones(EquipoID,Estado) VALUES (@EquipoID,@Estado); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_Reparaciones_Actualizar','P') IS NOT NULL DROP PROC usp_Reparaciones_Actualizar;
GO
CREATE PROC usp_Reparaciones_Actualizar @Id INT, @F1 INT, @F2 DATETIME2=NULL, @F3 NVARCHAR(30)=NULL AS
BEGIN UPDATE Reparaciones SET EquipoID=@F1, Estado=ISNULL(@F3,Estado) WHERE ReparacionID=@Id; END
GO
IF OBJECT_ID('usp_Reparaciones_Eliminar','P') IS NOT NULL DROP PROC usp_Reparaciones_Eliminar;
GO
CREATE PROC usp_Reparaciones_Eliminar @Id INT AS BEGIN DELETE FROM Reparaciones WHERE ReparacionID=@Id; END
GO

-- ASIGNACIONES
IF OBJECT_ID('usp_Asignaciones_Listar','P') IS NOT NULL DROP PROC usp_Asignaciones_Listar;
GO
CREATE PROC usp_Asignaciones_Listar AS
SELECT AsignacionID,ReparacionID,TecnicoID,FechaAsignacion FROM Asignaciones ORDER BY AsignacionID DESC;
GO
IF OBJECT_ID('usp_Asignaciones_Crear','P') IS NOT NULL DROP PROC usp_Asignaciones_Crear;
GO
CREATE PROC usp_Asignaciones_Crear @ReparacionID INT, @TecnicoID INT AS
BEGIN INSERT INTO Asignaciones(ReparacionID,TecnicoID) VALUES (@ReparacionID,@TecnicoID); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_Asignaciones_Actualizar','P') IS NOT NULL DROP PROC usp_Asignaciones_Actualizar;
GO
CREATE PROC usp_Asignaciones_Actualizar @Id INT, @F1 INT, @F2 INT, @F3 DATETIME2=NULL AS
BEGIN UPDATE Asignaciones SET ReparacionID=@F1, TecnicoID=@F2 WHERE AsignacionID=@Id; END
GO
IF OBJECT_ID('usp_Asignaciones_Eliminar','P') IS NOT NULL DROP PROC usp_Asignaciones_Eliminar;
GO
CREATE PROC usp_Asignaciones_Eliminar @Id INT AS BEGIN DELETE FROM Asignaciones WHERE AsignacionID=@Id; END
GO

-- DETALLES
IF OBJECT_ID('usp_DetallesReparacion_Listar','P') IS NOT NULL DROP PROC usp_DetallesReparacion_Listar;
GO
CREATE PROC usp_DetallesReparacion_Listar AS
SELECT DetalleID,ReparacionID,Descripcion,FechaInicio,FechaFin FROM DetallesReparacion ORDER BY DetalleID DESC;
GO
IF OBJECT_ID('usp_DetallesReparacion_Crear','P') IS NOT NULL DROP PROC usp_DetallesReparacion_Crear;
GO
CREATE PROC usp_DetallesReparacion_Crear @ReparacionID INT, @Descripcion NVARCHAR(500), @FechaInicio DATETIME2=NULL, @FechaFin DATETIME2=NULL AS
BEGIN INSERT INTO DetallesReparacion(ReparacionID,Descripcion,FechaInicio,FechaFin) VALUES (@ReparacionID,@Descripcion,@FechaInicio,@FechaFin); SELECT SCOPE_IDENTITY(); END
GO
IF OBJECT_ID('usp_DetallesReparacion_Actualizar','P') IS NOT NULL DROP PROC usp_DetallesReparacion_Actualizar;
GO
CREATE PROC usp_DetallesReparacion_Actualizar @Id INT, @F1 INT, @F2 NVARCHAR(500), @F3 DATETIME2=NULL, @F4 DATETIME2=NULL AS
BEGIN UPDATE DetallesReparacion SET ReparacionID=@F1, Descripcion=@F2, FechaInicio=@F3, FechaFin=@F4 WHERE DetalleID=@Id; END
GO
IF OBJECT_ID('usp_DetallesReparacion_Eliminar','P') IS NOT NULL DROP PROC usp_DetallesReparacion_Eliminar;
GO
CREATE PROC usp_DetallesReparacion_Eliminar @Id INT AS BEGIN DELETE FROM DetallesReparacion WHERE DetalleID=@Id; END
GO

-- ==================== BUSQUEDAS Y REPORTES ====================
IF OBJECT_ID('usp_Reparaciones_Buscar','P') IS NOT NULL DROP PROC usp_Reparaciones_Buscar;
GO
CREATE PROC usp_Reparaciones_Buscar
  @Estado NVARCHAR(30) = NULL,
  @Desde  DATE = NULL,
  @Hasta  DATE = NULL,
  @TecnicoID INT = NULL
AS
BEGIN
  SET NOCOUNT ON;

  ;WITH Base AS (
    SELECT R.ReparacionID, R.EquipoID, R.FechaSolicitud, R.Estado,
           T.TecnicoID, T.Nombre AS TecnicoNombre,
           E.TipoEquipo, E.Modelo, U.Nombre AS Cliente
    FROM Reparaciones R
    JOIN Equipos E ON E.EquipoID = R.EquipoID
    JOIN Usuarios U ON U.UsuarioID = E.UsuarioID
    LEFT JOIN Asignaciones A ON A.ReparacionID = R.ReparacionID
    LEFT JOIN Tecnicos T ON T.TecnicoID = A.TecnicoID
  )
  SELECT *
  FROM Base
  WHERE (@Estado IS NULL OR Estado=@Estado)
    AND (@Desde IS NULL OR CONVERT(date,FechaSolicitud) >= @Desde)
    AND (@Hasta IS NULL OR CONVERT(date,FechaSolicitud) <= @Hasta)
    AND (@TecnicoID IS NULL OR TecnicoID = @TecnicoID)
  ORDER BY ReparacionID DESC;
END
GO

IF OBJECT_ID('usp_Reportes_Reparaciones','P') IS NOT NULL DROP PROC usp_Reportes_Reparaciones;
GO
CREATE PROC usp_Reportes_Reparaciones
  @Desde DATE = NULL,
  @Hasta DATE = NULL,
  @Estado NVARCHAR(30) = NULL,
  @TecnicoID INT = NULL
AS
BEGIN
  SET NOCOUNT ON;
  SELECT 
    CONVERT(date,R.FechaSolicitud) AS Fecha,
    R.Estado,
    COUNT(*) AS Total
  FROM Reparaciones R
  LEFT JOIN Asignaciones A ON A.ReparacionID = R.ReparacionID
  WHERE (@Desde IS NULL OR CONVERT(date,R.FechaSolicitud) >= @Desde)
    AND (@Hasta IS NULL OR CONVERT(date,R.FechaSolicitud) <= @Hasta)
    AND (@Estado IS NULL OR R.Estado=@Estado)
    AND (@TecnicoID IS NULL OR A.TecnicoID=@TecnicoID)
  GROUP BY CONVERT(date,R.FechaSolicitud), R.Estado
  ORDER BY Fecha DESC;
END
GO
