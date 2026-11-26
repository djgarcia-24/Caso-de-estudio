-- ejecutar con usurio admin `
 alter session set "_ORACLE_SCRIPT" = TRUE;
 create user MERCADO_INT_FLORES identified by FLORES;
 GRANT CONNECT, RESOURCE TO MERCADO_INT_FLORES;
 
