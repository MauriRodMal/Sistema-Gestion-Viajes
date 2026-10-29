USE master

GO

if exists(Select * FROM SysDataBases WHERE name='GestionViajes')
BEGIN

	DROP DATABASE GestionViajes

END
go

CREATE DATABASE GestionViajes
go

USE GestionViajes
go

CREATE TABLE Compañias
(
	Nombre VARCHAR(20) PRIMARY KEY,
	Direccion VARCHAR(50) NOT NULL, 
	Telefono VARCHAR (9) CHECK (Telefono LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' OR Telefono LIKE'[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
)
GO

CREATE TABLE Terminales
(
	Codigo CHAR(6) CHECK (Codigo NOT LIKE '%[^a-z]%' AND LTRIM(LEN(Codigo)) = 6) PRIMARY KEY,
	NombreCiudad VARCHAR (50) NOT NULL 
)
GO

CREATE TABLE TerminalesInternacionales
(
	CodTermint CHAR(6) FOREIGN KEY REFERENCES Terminales(Codigo) PRIMARY KEY, 
	Pais VARCHAR(20) NOT NULL
)
GO

CREATE TABLE TerminalesNacionales
(
	CodTermnac CHAR(6)  FOREIGN KEY REFERENCES Terminales(Codigo) PRIMARY KEY, 
	Taxi BIT NOT NULL
)
GO

CREATE TABLE Viajes
(
	idViaje INT IDENTITY PRIMARY KEY,
	NomCompania VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES compañias(Nombre),
	CodTerminal CHAR(6) NOT NULL FOREIGN KEY REFERENCES Terminales(Codigo),
	FechHorSalida DATETIME NOT NULL CHECK(FechHorSalida >= getdate()),
	FechHorLlegada DATETIME NOT NULL,
	CantPasajeros TINYINT NOT NULL CHECK (CantPasajeros >= 1 and CantPasajeros <= 50),
	Precio DECIMAL(10,3) NOT NULL CHECK (Precio >=0),
	Anden TINYINT NOT NULL CHECK (Anden >= 1 AND Anden <= 35),
	CHECK (FechHorLlegada > FechHorSalida)	
)
GO

-----------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------  TERMINALES  ---------------------------------------------------------------------------------
CREATE PROCEDURE EliminarTerminal
@codigo char(6)
AS
BEGIN
	if not exists (select * from Terminales where Codigo = @codigo)
		return -1
	if exists (select * from Viajes where CodTerminal = @codigo)
		return -2
	
	begin tran
	delete from TerminalesInternacionales where CodTermint = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	delete from TerminalesNacionales where CodTermnac = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	delete from Terminales where Codigo = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	commit tran

	return 1
END
GO

CREATE PROC ModificarTerminalNacional
@codigo char(6),
@ciudad varchar (50),
@taxi bit
as
begin
	if not exists(select CodTermnac from TerminalesNacionales where CodTermnac = @codigo)
		return -1
	
	begin tran
	
	update TerminalesNacionales
	set Taxi = @taxi
	where CodTermnac = @codigo
	if (@@error != 0)
	begin
		rollback tran
		return -2
	end

	update Terminales
	set NombreCiudad = @ciudad
	where Codigo = @codigo
	if (@@error != 0)
	begin
		rollback tran
		return -3
	end

	commit tran
	return 1
end
go

CREATE PROC ModificarTerminalInternacional
@codigo char(6),
@ciudad varchar (50),
@pais varchar(20)
as
begin
	if not exists(select CodTermint from TerminalesInternacionales where CodTermint = @codigo)
		return -1
	
	begin tran
	
	update TerminalesInternacionales
	set Pais = @pais
	where CodTermint = @codigo
	if (@@error != 0)
	begin
		rollback tran
		return -2
	end

	update Terminales
	set NombreCiudad = @ciudad
	where Codigo = @codigo
	if (@@error != 0)
	begin
		rollback tran
		return -3
	end

	commit tran
	return 1
end
go

CREATE PROC AgregarTerminalNacional
@codigo char(6),
@ciudad varchar (50),
@taxi bit
AS
BEGIN
	if exists (select * from Terminales where Codigo = @codigo)
		return -1
	 
	begin tran

	INSERT Terminales(Codigo, NombreCiudad) VALUES (@codigo, @ciudad)
	if(@@error != 0)
	begin
		rollback tran
		return -2
	end

	INSERT TerminalesNacionales(CodTermnac, Taxi) VALUES (@codigo, @taxi)
	if(@@error != 0)
	begin
		rollback tran
		return -3
	end
	
	Commit tran
	return 1
END
GO

CREATE PROC AgregarTerminalInternacional
@codigo char(6),
@ciudad varchar (50),
@pais varchar(20)
AS
BEGIN
	if exists (select * from Terminales where Codigo = @codigo)
		return -1
	 
	begin tran

	INSERT Terminales(Codigo, NombreCiudad) VALUES (@codigo, @ciudad)
	if(@@error != 0)
	begin
		rollback tran
		return -2
	end

	INSERT TerminalesInternacionales(CodTermint, Pais) VALUES (@codigo, @pais)
	if(@@error != 0)
	begin
		rollback tran
		return -3
	end
	
	Commit tran
	return 1
END
GO

CREATE PROC BuscarTerminalNacional
@codigo char(6)
as
begin
	Select *
	From TerminalesNacionales inner join Terminales
	on TerminalesNacionales.CodTermnac = Terminales.Codigo
	and TerminalesNacionales.CodTermnac = @codigo
end
go

CREATE PROC BuscarTerminalInternacional
@codigo char(6)
as
begin
	Select *
	From TerminalesInternacionales inner join Terminales
	on TerminalesInternacionales.CodTermint = Terminales.Codigo
	and TerminalesInternacionales.CodTermint = @codigo
end
go
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------	COMPAÑIAS  ---------------------------------------------------------------------------------
CREATE PROCEDURE EliminarCompañia
@nombre VARCHAR(20)
AS
BEGIN
	if not exists (select * from Compañias where Nombre = @nombre)
		return -1
	if exists (select * from Viajes where NomCompania = @nombre)
		return -2
	
	begin tran

	delete from Compañias where Nombre = @nombre
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end

	commit tran
	return 1
END
GO

CREATE PROC ModificarCompañia
@Nombre VARCHAR(20),
@Direccion VARCHAR(50),
@Telefono VARCHAR (9)
as
begin
	if not exists(select Nombre from Compañias where Nombre = @Nombre)
		return -1
	
	begin tran
	
	update Compañias
	set Direccion = @Direccion, Telefono = @Telefono
	where Nombre = @Nombre
	if (@@error != 0)
	begin
		rollback tran
		return -2
	end

	commit tran
	return 1
end
go

CREATE PROC AgregarCompañia
@Nombre VARCHAR(20),
@Direccion VARCHAR(50),
@Telefono VARCHAR (9)
AS
BEGIN
	if exists (select * from Compañias where Nombre = @Nombre)
		return -1
	 
	begin tran

	INSERT Compañias(Nombre, Direccion, Telefono) Values (@Nombre, @Direccion, @Telefono)
	if(@@error != 0)
	begin
		rollback tran
		return -2
	end

	Commit tran
	return 1
END
GO

CREATE PROC BuscarCompañia
@Nombre VARCHAR(20)
as
begin
	Select *
	From Compañias
	where Nombre = @Nombre
end
go

-----------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------  VIAJES  ---------------------------------------------------------------------------------

CREATE PROC AgregarViaje
@NomCompania VARCHAR(20),
@CodTerminal CHAR(6),
@FechHorSalida DATETIME,
@FechHorLlegada DATETIME,
@CantPasajeros TINYINT,
@Precio DECIMAL(10,3),
@Anden TINYINT
AS
BEGIN
	set dateformat dmy;
	if not exists (select * from Compañias where Nombre = @NomCompania)
	return -1
	if not exists (select * from Terminales where Codigo = @CodTerminal)
	return -2
	   
	INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES (@NomCompania, @CodTerminal, @FechHorSalida, @FechHorLlegada, @CantPasajeros, @Precio, @Anden)
	if(@@error != 0)
	begin
		return -3
	end
	
	RETURN 1 + CAST(SCOPE_IDENTITY() AS INT)
END
GO

-----------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------  Listados  ---------------------------------------------------------------------------------

CREATE PROC ListadoCompañias
as
begin
	select Nombre, Direccion,Telefono
	from Compañias
end
go

-- exec ListadoCompañias

CREATE PROC ListadoTerminalesNacionales
as
begin
	select TerminalesNacionales.CodTermnac, NombreCiudad, Taxi
	from TerminalesNacionales
	left join Terminales on Terminales.Codigo = TerminalesNacionales.CodTermnac
	group by TerminalesNacionales.CodTermnac, NombreCiudad, taxi
end
go

-- exec ListadoTerminalesNacionales

CREATE PROC ListadoTerminalesInternacionales
as
begin
	select TerminalesInternacionales.CodTermint,NombreCiudad, Pais
	from TerminalesInternacionales
	left join Terminales on Terminales.Codigo = TerminalesInternacionales.CodTermint
	group by TerminalesInternacionales.CodTermint, NombreCiudad,pais
end
go

-- exec ListadoTerminalesInternacionales

create proc ListadoVMA	
@CodTerminal varchar(6), @mes int, @año int 
as
begin
		if not exists (select * from Terminales where codigo = @CodTerminal)
				return -2

		if not exists (select * from Viajes v where v.CodTerminal = @CodTerminal and Month(v.FechHorSalida) = @mes and Year(v.FechHorSalida) = @año)
				return -1

		select *
		from Viajes V 
		where v.CodTerminal = @CodTerminal and Month(v.FechHorSalida) = @mes and Year(v.FechHorSalida) = @año

		return 1
end
go

-----------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------- DATOS DE PRUEBA -----------------------------------------------------------------------------

INSERT Compañias Values('Mauricio sa','18 de julio 3690','092079985')
INSERT Compañias Values('Fabian sa','ejido 4526' ,'092079985')
INSERT Compañias Values('Pedro sa','20 de febrero 6325','092079985')
INSERT Compañias Values('Juana sa', 'maldonado 6653','092079985')
insert into Compañias values('cot','Calle 1','092079985')
insert into Compañias values('copsa','Calle 1','092079985')
insert into Compañias values('turil','Calle 1','092079985')
insert into Compañias values('cynsa','Calle 1','092079985')

INSERT Terminales Values('qwerty', 'Sao Pablo')
INSERT Terminales Values('asdfgh', 'Bogota')
INSERT Terminales Values('zxcvbn', 'Tacuarembo')
INSERT Terminales Values('poiuyt', 'Tacuarembo')
INSERT Terminales Values('lkjhgf', 'Florida')
insert into Terminales values('paycan','Canelones')
insert into Terminales values('payriv','Rivera')
insert into Terminales values('payroc','Rocha')
insert into Terminales values('paysal','Salto')
insert into Terminales values('paylav','Lavalleja')
insert into Terminales values('paytyt','Treinta y tres')
insert into Terminales values('payflo','Florida')
insert into Terminales values('paycol','Colonia')
insert into Terminales values('paymon','Montevideo')

insert into Terminales values('paybra','Calle 4')
insert into Terminales values('payarg','Calle 2')
insert into Terminales values('paychi','Calle 2')
insert into Terminales values('paypar','Calle 1')

INSERT TerminalesInternacionales Values('qwerty', 'Brasil')
INSERT TerminalesInternacionales Values('asdfgh', 'Colombia')
insert into TerminalesInternacionales values('paybra','Brasil')
insert into TerminalesInternacionales values('payarg','Argentina')
insert into TerminalesInternacionales values('paychi','Chile')
insert into TerminalesInternacionales values('paypar','Paraguay')

INSERT TerminalesNacionales Values('zxcvbn', 1)
INSERT TerminalesNacionales Values('poiuyt', 0)
INSERT TerminalesNacionales Values('lkjhgf', 0)
insert into TerminalesNacionales values('paycan',1)
insert into TerminalesNacionales values('payriv',1)
insert into TerminalesNacionales values('payroc',0)
insert into TerminalesNacionales values('paysal',0)
insert into TerminalesNacionales values('paylav',0)
insert into TerminalesNacionales values('paytyt',1)
insert into TerminalesNacionales values('payflo',1)
insert into TerminalesNacionales values('paycol',0)
insert into TerminalesNacionales values('paymon',1)

Set dateformat dmy 

INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES ('Mauricio sa', 'qwerty', '25/12/2027 10:00', '25/12/2027 12:00', 26, 6000, 24)
INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES ('Mauricio sa', 'qwerty', '25/12/2027 10:00', '25/12/2027 12:00', 34, 5000, 2)
INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES ('Fabian sa', 'asdfgh', '25/12/2027 11:00', '25/12/2027 13:00', 50, 956, 15)
INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES ('Pedro sa', 'zxcvbn', '25/12/2027 10:00', '25/12/2027 12:00', 3, 756, 11)
INSERT INTO Viajes (NomCompania, CodTerminal, FechHorSalida, FechHorLlegada, CantPasajeros, Precio, Anden) VALUES ('Juana sa', 'poiuyt', '25/12/2027 11:00', '25/12/2027 13:00', 49, 562, 34)

GO