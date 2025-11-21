-- ============================================
-- SCRIPT DDL - CLÍNICA MÉDICA
-- Banco de Dados: clinica_medica
-- Sistema: SQL Server
-- ============================================
-- Este script cria o banco de dados e todas as
-- tabelas necessárias para o sistema de gestão
-- de uma clínica médica.
-- ============================================

-- ============================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ============================================

-- Remove o banco de dados se já existir
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'clinica_medica')
BEGIN
    ALTER DATABASE clinica_medica SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE clinica_medica;
END
GO

-- Cria o banco de dados
CREATE DATABASE clinica_medica;
GO

-- Seleciona o banco de dados criado
USE clinica_medica;
GO

-- ============================================
-- CRIAÇÃO DAS TABELAS
-- ============================================

-- Tabela: PACIENTE
-- Armazena informações dos pacientes da clínica
CREATE TABLE paciente (
    cpf VARCHAR(14) NOT NULL,
    nome VARCHAR(40) NOT NULL,
    telefone VARCHAR(14) NULL,
    numero_plano INT NULL,
    tipo_plano VARCHAR(20) NULL,
    
    -- Chave primária
    CONSTRAINT PK_paciente PRIMARY KEY (cpf)
);
GO

-- Tabela: MÉDICO
-- Armazena informações dos médicos da clínica
CREATE TABLE medico (
    crm INT NOT NULL,
    nome VARCHAR(40) NOT NULL,
    especialidade VARCHAR(20) NULL,
    
    -- Chave primária
    CONSTRAINT PK_medico PRIMARY KEY (crm)
);
GO

-- Tabela: EXAME
-- Armazena os tipos de exames disponíveis na clínica
CREATE TABLE exame (
    codigo INT NOT NULL,
    descricao VARCHAR(20) NOT NULL,
    valor MONEY NULL,
    
    -- Chave primária
    CONSTRAINT PK_exame PRIMARY KEY (codigo)
);
GO

-- Tabela: CONSULTA
-- Armazena o registro das consultas médicas realizadas
CREATE TABLE consulta (
    numero_consulta INT NOT NULL IDENTITY(1000, 1),
    data_consulta DATE NULL,
    horario_consulta TIME NULL,
    fk_paciente_cpf VARCHAR(14) NOT NULL,
    fk_medico_crm INT NOT NULL,
    
    -- Chave primária
    CONSTRAINT PK_consulta PRIMARY KEY (numero_consulta)
);
GO

-- Tabela: PEDIDO_EXAME
-- Armazena os pedidos de exames solicitados durante as consultas
CREATE TABLE pedido_exame (
    numero_pedido INT NOT NULL IDENTITY(2000, 1),
    resultado VARCHAR(10) NULL,
    data_pedido DATE NULL,
    fk_consulta_numero_consulta INT NOT NULL,
    fk_exame_codigo INT NOT NULL,
    
    -- Chave primária
    CONSTRAINT PK_pedido_exame PRIMARY KEY (numero_pedido)
);
GO

-- ============================================
-- CRIAÇÃO DAS CHAVES ESTRANGEIRAS (FOREIGN KEYS)
-- ============================================

-- Foreign Key: CONSULTA -> PACIENTE
-- Relaciona cada consulta com um paciente
ALTER TABLE consulta
ADD CONSTRAINT FK_consulta_paciente 
FOREIGN KEY (fk_paciente_cpf) 
REFERENCES paciente(cpf) 
ON DELETE CASCADE;
GO

-- Foreign Key: CONSULTA -> MÉDICO
-- Relaciona cada consulta com um médico
ALTER TABLE consulta
ADD CONSTRAINT FK_consulta_medico 
FOREIGN KEY (fk_medico_crm) 
REFERENCES medico(crm) 
ON DELETE CASCADE;
GO

-- Foreign Key: PEDIDO_EXAME -> CONSULTA
-- Relaciona cada pedido de exame com uma consulta
ALTER TABLE pedido_exame
ADD CONSTRAINT FK_pedido_exame_consulta 
FOREIGN KEY (fk_consulta_numero_consulta) 
REFERENCES consulta(numero_consulta) 
ON DELETE CASCADE;
GO

-- Foreign Key: PEDIDO_EXAME -> EXAME
-- Relaciona cada pedido de exame com um tipo de exame
ALTER TABLE pedido_exame
ADD CONSTRAINT FK_pedido_exame_exame 
FOREIGN KEY (fk_exame_codigo) 
REFERENCES exame(codigo) 
ON DELETE CASCADE;
GO

-- ============================================
-- VERIFICAÇÃO DA ESTRUTURA CRIADA
-- ============================================

-- Verifica se todas as tabelas foram criadas
SELECT 
    TABLE_NAME AS 'Tabela',
    TABLE_TYPE AS 'Tipo'
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

-- Verifica todas as chaves estrangeiras criadas
SELECT 
    fk.name AS 'Constraint',
    OBJECT_NAME(fk.parent_object_id) AS 'Tabela',
    COL_NAME(fc.parent_object_id, fc.parent_column_id) AS 'Coluna FK',
    OBJECT_NAME(fk.referenced_object_id) AS 'Tabela Referenciada',
    COL_NAME(fc.referenced_object_id, fc.referenced_column_id) AS 'Coluna Referenciada'
FROM sys.foreign_keys AS fk
INNER JOIN sys.foreign_key_columns AS fc
ON fk.object_id = fc.constraint_object_id
ORDER BY OBJECT_NAME(fk.parent_object_id);
GO

PRINT '============================================';
PRINT 'Banco de dados criado com sucesso!';
PRINT 'Todas as tabelas e relacionamentos foram criados.';
PRINT '============================================';
GO

