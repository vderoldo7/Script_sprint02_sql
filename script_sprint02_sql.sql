-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2025-09-17 08:51:19 BRT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE T_HSCS_ACESSO_PACIENTE 
    ( 
     Id_acesso                   INTEGER  NOT NULL , 
     Id_login_paciente           INTEGER  NOT NULL , 
     Nm_senha_paciente           NUMBER (8) , 
     CPF                         VARCHAR2 (15)  NOT NULL , 
     Rg                          VARCHAR2 (15) , 
     Nm_completo                 VARCHAR2 (50) , 
     T_HSCS_PACIENTE_Id_paciente INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX T_HSCS_ACESSO_PACIENTE__IDX ON T_HSCS_ACESSO_PACIENTE 
    ( 
     T_HSCS_PACIENTE_Id_paciente ASC 
    ) 
;

ALTER TABLE T_HSCS_ACESSO_PACIENTE 
    ADD CONSTRAINT T_HSCS_ACESSO_PACIENTE_PK PRIMARY KEY ( Id_acesso ) ;

ALTER TABLE T_HSCS_ACESSO_PACIENTE 
    ADD CONSTRAINT T_HSCS_ACESSO_PACIENTE_CPF_UN UNIQUE ( CPF ) ;

CREATE TABLE T_HSCS_ASSSISTENTE 
    ( 
     Id_assistente               INTEGER  NOT NULL , 
     Consulta                    VARCHAR2 (30)  NOT NULL , 
     Msg_medico                  VARCHAR2 (100) , 
     T_HSCS_PACIENTE_Id_paciente INTEGER  NOT NULL 
    ) 
;

ALTER TABLE T_HSCS_ASSSISTENTE 
    ADD CONSTRAINT T_HSCS_ASSSISTENTE_PK PRIMARY KEY ( Id_assistente ) ;

CREATE TABLE T_HSCS_CONSULTA 
    ( 
     Id_paciente                 INTEGER  NOT NULL , 
     Dt_consulta                 Date  NOT NULL , 
     Id_consulta                 INTEGER  NOT NULL , 
     T_HSCS_PACIENTE_Id_paciente INTEGER  NOT NULL 
    ) 
;

ALTER TABLE T_HSCS_CONSULTA 
    ADD CONSTRAINT T_HSCS_CONSULTA_PK PRIMARY KEY ( Id_consulta ) ;

CREATE TABLE T_HSCS_EXAME 
    ( 
     Id_paciente                 INTEGER  NOT NULL , 
     Tp_exame                    VARCHAR2 (20) , 
     Id_exame                    INTEGER  NOT NULL , 
     T_HSCS_CONSULTA_Id_consulta INTEGER  NOT NULL , 
     T_HSCS_PACIENTE_Id_paciente INTEGER  NOT NULL 
    ) 
;

ALTER TABLE T_HSCS_EXAME 
    ADD CONSTRAINT T_HSCS_EXAME_PK PRIMARY KEY ( Id_exame, T_HSCS_PACIENTE_Id_paciente ) ;

CREATE TABLE T_HSCS_PACIENTE 
    ( 
     Id_paciente    INTEGER  NOT NULL , 
     Nm_completo    VARCHAR2 (100) , 
     Rg             VARCHAR2 (20)  NOT NULL , 
     Dt_nascimento  DATE , 
     Sexo           VARCHAR2 (20) , 
     Altura         NUMBER (1,2) , 
     Peso           NUMBER (2) , 
     Email_paciente VARCHAR2 (20) 
    ) 
;

ALTER TABLE T_HSCS_PACIENTE 
    ADD CONSTRAINT T_HSCS_PACIENTE_PK PRIMARY KEY ( Id_paciente ) ;



ALTER TABLE T_HSCS_PACIENTE 
    ADD CONSTRAINT UN_EMAIL_PACIENTE UNIQUE ( Email_paciente ) ;


ALTER TABLE T_HSCS_ACESSO_PACIENTE 
    ADD CONSTRAINT FK_ACESSO_PACIENTE_PACIENTE FOREIGN KEY 
    ( 
     T_HSCS_PACIENTE_Id_paciente
    ) 
    REFERENCES T_HSCS_PACIENTE 
    ( 
     Id_paciente
    ) 
;


ALTER TABLE T_HSCS_ASSSISTENTE 
    ADD CONSTRAINT FK_ASSSISTENTE_PACIENTE FOREIGN KEY 
    ( 
     T_HSCS_PACIENTE_Id_paciente
    ) 
    REFERENCES T_HSCS_PACIENTE 
    ( 
     Id_paciente
    ) 
;


ALTER TABLE T_HSCS_CONSULTA 
    ADD CONSTRAINT FK_CONSULTA_PACIENTE FOREIGN KEY 
    ( 
     T_HSCS_PACIENTE_Id_paciente
    ) 
    REFERENCES T_HSCS_PACIENTE 
    ( 
     Id_paciente
    ) 
;


ALTER TABLE T_HSCS_EXAME 
    ADD CONSTRAINT FK_EXAME_CONSULTA FOREIGN KEY 
    ( 
     T_HSCS_CONSULTA_Id_consulta
    ) 
    REFERENCES T_HSCS_CONSULTA 
    ( 
     Id_consulta
    ) 
;


ALTER TABLE T_HSCS_EXAME 
    ADD CONSTRAINT FK_EXAME_PACIENTE FOREIGN KEY 
    ( 
     T_HSCS_PACIENTE_Id_paciente
    ) 
    REFERENCES T_HSCS_PACIENTE 
    ( 
     Id_paciente
    ) 
;
ALTER TABLE T_HSCS_PACIENTE
    ADD CONSTRAINT CK_PESO
    CHECK   (Peso > 0);

ALTER TABLE T_HSCS_PACIENTE
    ADD CONSTRAINT CK_ALTURA
    CHECK   (Altura > 0);

ALTER TABLE T_HSCS_PACIENTE
    ADD CONSTRAINT CK_SEXO
    CHECK   (Sexo IN ('M','F'));




-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             5
-- CREATE INDEX                             1
-- ALTER TABLE                             12
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
