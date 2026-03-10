CREATE DATABASE BD_TEST

USE BD_TEST

CREATE TABLE USUARIO 
( id int IDENTITY(1,1) PRIMARY KEY NOT NULL, 
usuario varchar(50) NOT NULL, 
contrasena varchar(50) NOT NULL, 
intentos int NOT NULL, 
nivelSeg decimal(18,0) NOT NULL, 
fechaReg date );

--Insertar Usuario
CREATE PROCEDURE SP_INSERTAR_USUARIO @usuario varchar(50) ,@contrasena varchar(250) ,@intentos int ,@nivelSeg decimal(18,0) ,@fechaReg date AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[USUARIO] ([usuario] ,[contrasena] ,[intentos] ,[nivelSeg] ,[fechaReg]) VALUES (@usuario ,@contrasena ,@intentos ,@nivelSeg ,@fechaReg) END

--Seleccionar Usuario
CREATE PROCEDURE SP_SELECCIONAR_USUARIO @id int AS BEGIN SET NOCOUNT ON; SELECT usuario ,contrasena ,intentos ,nivelSeg ,fechaReg FROM [dbo].[USUARIO] WHERE id = @id END

--Actualizar Usuario
CREATE PROCEDURE SP_ACTUALIZAR_USUARIO @usuario varchar(50) ,@contrasena varchar(250) ,@intentos int ,@nivelSeg decimal(18,0) ,@fechaReg date ,@id int AS BEGIN SET NOCOUNT ON; UPDATE USUARIO SET usuario = @usuario ,contrasena = @contrasena ,intentos = @intentos ,nivelSeg = @nivelSeg ,fechaReg = @fechaReg WHERE id = @id END

--Eliminar Usuario
CREATE PROCEDURE SP_ELIMINAR_USUARIO @id int AS BEGIN SET NOCOUNT ON; DELETE FROM USUARIO WHERE id = @id END

--Seleccionar todos los usuarios
CREATE PROCEDURE SP_SELECCIONAR_ALL_USUARIO AS SELECT * FROM USUARIO



