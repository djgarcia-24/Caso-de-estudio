
-- ejecutar con usurio MERCADO_INT_FLORES  `
 ALTER SESSION SET CURRENT_SCHEMA= MERCADO_INT_FLORES;
 --------------------------------------------------------
--  DDL for Table CASA_SUBASTADORA
--------------------------------------------------------

  CREATE TABLE "CASA_SUBASTADORA" 
   (	"ID" NUMBER(3,0), 
	"NOMBRE" VARCHAR2(70) NOT NULL ENABLE
   ) ;
ALTER TABLE "CASA_SUBASTADORA" ADD CONSTRAINT "PK_CASA_SUBASTADORA" PRIMARY KEY ("ID")
--------------------------------------------------------
--  DDL for Table FLOR_CORTE
--------------------------------------------------------

  CREATE TABLE "FLOR_CORTE" 
   (	"ID" NUMBER(5,0), 
	"NOMBRE_COMUN" VARCHAR2(60) NOT NULL ENABLE, 
	"GENERO_ESPECIE" VARCHAR2(70) NOT NULL ENABLE, 
	"ETIMOLOGIA" VARCHAR2(250) NOT NULL ENABLE, 
	"COLORES" VARCHAR2(150) NOT NULL ENABLE, 
	"TEMPERATURA" NUMBER(3,1) NOT NULL ENABLE
   ) ;
ALTER TABLE "FLOR_CORTE" ADD CONSTRAINT "PK_FLOR_CORTE" PRIMARY KEY ("ID")
--------------------------------------------------------
--  DDL for Table FLORISTERIA
--------------------------------------------------------

  CREATE TABLE "FLORISTERIA" 
   (	"ID" NUMBER(5,0), 
	"NOMBRE" VARCHAR2(70) NOT NULL ENABLE, 
	"EMAIL" VARCHAR2(30) NOT NULL ENABLE
   ) ;
ALTER TABLE "FLORISTERIA" ADD CONSTRAINT "PK_FLORISTERIA" PRIMARY KEY ("ID")
  
 
 
--------------------------------------------------------
--  DDL for Table Pais
--------------------------------------------------------
  
  CREATE TABLE "PAIS" 
   (	"ID" NUMBER(5) CONSTRAINT PK_PAIS PRIMARY KEY, 
	"NOMBRE" VARCHAR2(70) NOT NULL ENABLE);
  
  
  
  
  

