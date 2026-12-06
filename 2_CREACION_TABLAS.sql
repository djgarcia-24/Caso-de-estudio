-- Ejecutar con usuario MERCADO_INT_FLORES  
 ALTER SESSION SET CURRENT_SCHEMA= MERCADO_INT_FLORES;
 --------------------------------------------------------
--  CONTACTO COMPRADOR
-------------------------------------------------------- 
CREATE TABLE CONTACTO_COMPRADOR (
    ID_FLORISTERIA  NUMBER(7) NOT NULL,
    ID              NUMBER(8) NOT NULL,
    
    NOMBRE          VARCHAR2(50) NOT NULL,
    APELLIDO        VARCHAR2(50) NOT NULL,
    DOC_IDENTIDAD   VARCHAR2(20) NOT NULL,
    CONSTRAINT PK_CONTAC_COMPRADOR PRIMARY KEY(ID_FLORISTERIA, ID )
    );

 --------------------------------------------------------
-- FLORISTERIA
--------------------------------------------------------
  CREATE TABLE FLORISTERIA
   (    ID NUMBER(7)  CONSTRAINT PK_FLORISTERIA PRIMARY KEY, 
        NOMBRE VARCHAR2(70) NOT NULL , 
        EMAIL VARCHAR2(50) NOT NULL UNIQUE 
   );

--------------------------------------------------------
--  AFILIADO
-------------------------------------------------------- 
CREATE TABLE AFILIADO (
    ID_FLORISTERIA      NUMBER(7) NOT NULL,
    ID_CASA_SUBASTADORA NUMBER(5) NOT NULL,
    
    FECHA_AFILIACION    DATE DEFAULT SYSDATE NOT NULL, 
    CONSTRAINT PK_AFILIADO PRIMARY KEY(ID_FLORISTERIA, ID_CASA_SUBASTADORA)
    );
    
 --------------------------------------------------------
--  CASA_SUBASTADORA
--------------------------------------------------------
  CREATE TABLE CASA_SUBASTADORA (
        ID NUMBER(5) CONSTRAINT PK_CASA_SUBASTADORA PRIMARY KEY, 
    
        ID_PAIS NUMBER(3) NOT NULL,
    
        NOMBRE VARCHAR2(70) NOT NULL 
    );

------------------------------------------------------
--  PAIS
--------------------------------------------------------
  CREATE TABLE PAIS
   (	ID NUMBER(3) CONSTRAINT PK_PAIS PRIMARY KEY, 
    
        NOMBRE VARCHAR2(70) NOT NULL CONSTRAINT UNIQUE_PAIS_NOMBRE UNIQUE);
        
--------------------------------------------------------
--  FLOR_CORTE
--------------------------------------------------------
  CREATE TABLE FLOR_CORTE
   (	ID NUMBER(6) CONSTRAINT PK_FLOR_CORTE PRIMARY KEY, 
    
        NOMBRE_COMUN VARCHAR2(60) NOT NULL , 
        GENERO_ESPECIE VARCHAR2(70) NOT NULL , 
        ETIMOLOGIA VARCHAR2(250) NOT NULL , 
        COLORES VARCHAR2(150) NOT NULL , 
        TEMPERATURA NUMBER(3,1) NOT NULL 
   );


--------------------------------------------------------
--  PRODUCTOR
-------------------------------------------------------- 
CREATE TABLE PRODUCTOR (
    ID          NUMBER(6) CONSTRAINT PK_PRODUCTOR PRIMARY KEY,
    
    ID_PAIS     NUMBER(3) NOT NULL,
    
    NOMBRE      VARCHAR2(80) NOT NULL,
    PAGINA_WEB  VARCHAR2(120) NOT NULL, 
    DIRECCION   VARCHAR2(200) NOT NULL
);
    
--------------------------------------------------------
--  CATALOGO PRODUCTOR
-------------------------------------------------------- 
CREATE TABLE CATALOGO_PRODUCTOR (
    ID_FLOR         NUMBER(6) NOT NULL,
    ID_PRODUCTOR    NUMBER(6) NOT NULL,
    COD_VBN         NUMBER(8) NOT NULL,    
    
    NOMBRE_PROPIO   VARCHAR2(80) NOT NULL,
    DESCRIPCION     VARCHAR2(255), 
    
    CONSTRAINT PK_CAT_PROD PRIMARY KEY (ID_FLOR, ID_PRODUCTOR, COD_VBN)
);
--------------------------------------------------------
--  CONTRATO
-------------------------------------------------------- 
CREATE TABLE CONTRATO (
    ID_CASA_SUBASTADORA     NUMBER(5) NOT NULL,
    ID_PRODUCTOR            NUMBER(6) NOT NULL,
    NUMERO                  NUMBER(8) NOT NULL CONSTRAINT CONTRATO_NUMERO_UNICO  UNIQUE ,
        
    PRODUCCION_TOTAL        NUMBER(10) NOT NULL,
    CLASIFICACION           VARCHAR2(7) NOT NULL CONSTRAINT CHK_CONT_CLASIF CHECK (CLASIFICACION IN ('CA','CB','CC','CG','KA')),
    FECHA_EMISION           DATE DEFAULT SYSDATE NOT NULL,
    
    CANCELADO               VARCHAR2(2) CONSTRAINT CHECK_CONST_CANCELADO CHECK (CANCELADO  = 'SI' ),
    NUM_CONTRATO_RENOVADO   NUMBER(8)   CONSTRAINT   NUM_CONT_RENOV_UNICO   UNIQUE,

    
    CONSTRAINT PK_CONTRATO PRIMARY KEY (ID_CASA_SUBASTADORA, ID_PRODUCTOR, NUMERO)
    );

--------------------------------------------------------
--  DETALLE CONTRATO
-------------------------------------------------------- 
CREATE TABLE DETALLE_CONTRATO (
    ID_PRODUCTOR    NUMBER(6) NOT NULL,
    ID_CASA_SUBASTADORA     NUMBER(5) NOT NULL,
    ID_FLOR_CORTE NUMBER(6) NOT NULL ,
    COD_VBN_CATALOGO         NUMBER(8) NOT NULL,
    NUMERO_CONTRATO NUMBER(8) NOT NULL,
    
    CANTIDAD        NUMBER(8) NOT NULL, 
    
    CONSTRAINT PK_DETALLE_CONTRATO PRIMARY KEY (ID_PRODUCTOR, ID_CASA_SUBASTADORA, ID_FLOR_CORTE , COD_VBN_CATALOGO, NUMERO_CONTRATO)
    );

--------------------------------------------------------
--  PAGOS_MULTA
--------------------------------------------------------
CREATE TABLE PAGOS_MULTA (

    ID_PRODUCTOR    NUMBER(6) NOT NULL,
    ID_CASA_SUBASTADORA     NUMBER(5) NOT NULL,
    NUMERO_CONTRATO NUMBER(8) NOT NULL,
    ID              NUMBER(8) NOT NULL CONSTRAINT ID_PAGOS UNIQUE ,
    
    FECHA_PAGO      DATE DEFAULT SYSDATE NOT NULL,
    MONTO           NUMBER(10,2) NOT NULL,
    TIPO            VARCHAR2(15) NOT NULL CONSTRAINT CHK_PAGOS_MULTA_TIPO CHECK (TIPO IN ('MULTA','MEMBRESIA','COMISION')),
    
    CONSTRAINT PK_PAGOS_MULTA PRIMARY KEY (ID_PRODUCTOR, ID_CASA_SUBASTADORA, NUMERO_CONTRATO, ID)
);

--------------------------------------------------------
--  LOTE SUBASTADO
-------------------------------------------------------- 
CREATE TABLE LOTE_SUBASTADO (
    NUMERO_FACTURA  NUMBER(8) NOT NULL, 
    NUMERO          NUMBER(9)NOT NULL CONSTRAINT NUMERO_LOTE_UNICO UNIQUE ,
    
    ID_PRODUCTOR    NUMBER(6) NOT NULL,
    ID_CASA_SUBASTADORA     NUMBER(5) NOT NULL,
    ID_FLOR_CORTE NUMBER(6) NOT NULL ,
    COD_VBN_CATALOGO         NUMBER(8) NOT NULL,
    NUMERO_CONTRATO NUMBER(8) NOT NULL,
    
    
    
    
    CANTIDAD        NUMBER(8) NOT NULL,
    PRECIO_INICIAL  NUMBER(10,2) NOT NULL,
    BI              NUMBER(3,2) NOT NULL CONSTRAINT CHK_LOTE_BI CHECK(BI BETWEEN 0.5 AND 1), 
    PRECIO_FINAL    NUMBER(10,2) NOT NULL,
    FECHA_SUBASTA   DATE NOT NULL,
    
    
    CONSTRAINT PK_LOTE PRIMARY KEY (NUMERO_FACTURA, NUMERO)
);


--------------------------------------------------------
--  FACTURA COMPRA
-------------------------------------------------------- 
CREATE TABLE FACTURA_COMPRA (
    NUMERO                  NUMBER(8) CONSTRAINT PK_FACTURA PRIMARY KEY,
    
    ID_FLORISTERIA          NUMBER(7) NOT NULL,
    ID_CASA_SUBASTADORA     NUMBER(5) NOT NULL,



    FECHA_COMPRA_SUBASTA    DATE DEFAULT SYSDATE NOT NULL,
    MONTO_TOTAL             NUMBER(10,2) DEFAULT 0 NOT NULL,
    
    ENVIO VARCHAR2(2) CONSTRAINT CHK_FACT_ENVIO CHECK (ENVIO = 'SI' )
);