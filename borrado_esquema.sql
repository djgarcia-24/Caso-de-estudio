---se recomienda correr con admin y tener en cuenta que borra datos irreversiblemente
--el usuario debe estar desconectado o va a fallar
ALTER SESSION SET "_ORACLE_SCRIPT" = TRUE;
 DROP USER MERCADO_INT_FLORES CASCADE;
 