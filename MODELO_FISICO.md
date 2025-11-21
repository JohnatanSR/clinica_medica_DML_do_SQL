# Modelo Físico - Clínica Médica

## 1. Introdução

O modelo físico representa a implementação real do banco de dados no SQL Server, incluindo todos os detalhes técnicos de armazenamento, tipos de dados, constraints, índices e otimizações.

## 2. Especificações do Banco de Dados

### 2.1. Informações Gerais

- **SGBD**: Microsoft SQL Server
- **Nome do Banco**: `clinica_medica`
- **Collation**: Padrão do servidor (geralmente SQL_Latin1_General_CP1_CI_AS)
- **Encoding**: UTF-8 compatível

### 2.2. Estrutura de Armazenamento

O banco de dados utiliza:
- **Filegroup Primário**: Armazenamento padrão de todas as tabelas
- **Log File**: Arquivo de log transacional para recuperação

## 3. Especificações das Tabelas

### 3.1. Tabela: paciente

**Objetivo**: Armazenar informações dos pacientes da clínica.

**Estrutura Física**:

```sql
CREATE TABLE paciente (
    cpf VARCHAR(14) NOT NULL,
    nome VARCHAR(40) NOT NULL,
    telefone VARCHAR(14) NULL,
    numero_plano INT NULL,
    tipo_plano VARCHAR(20) NULL,
    CONSTRAINT PK_paciente PRIMARY KEY (cpf)
);
```

**Detalhamento dos Campos**:

| Campo | Tipo | Tamanho | Nullable | Descrição Técnica |
|-------|------|---------|----------|-------------------|
| cpf | VARCHAR | 14 bytes | NOT NULL | Chave primária. Armazena CPF no formato XXX.XXX.XXX-XX |
| nome | VARCHAR | 40 bytes | NOT NULL | Nome completo do paciente (máximo 40 caracteres) |
| telefone | VARCHAR | 14 bytes | NULL | Telefone no formato (XX) XXXXX-XXXX |
| numero_plano | INT | 4 bytes | NULL | Número do plano de saúde (valores de -2.147.483.648 a 2.147.483.647) |
| tipo_plano | VARCHAR | 20 bytes | NULL | Tipo do plano (ex: Básico, Premium, VIP) |

**Índices**:
- **Clustered Index**: `PK_paciente` (cpf) - Criado automaticamente pela PRIMARY KEY

**Estimativa de Armazenamento**:
- Tamanho médio por registro: ~92 bytes
- Com 1000 pacientes: ~92 KB
- Com 10000 pacientes: ~920 KB

### 3.2. Tabela: medico

**Objetivo**: Armazenar informações dos médicos da clínica.

**Estrutura Física**:

```sql
CREATE TABLE medico (
    crm INT NOT NULL,
    nome VARCHAR(40) NOT NULL,
    especialidade VARCHAR(20) NULL,
    CONSTRAINT PK_medico PRIMARY KEY (crm)
);
```

**Detalhamento dos Campos**:

| Campo | Tipo | Tamanho | Nullable | Descrição Técnica |
|-------|------|---------|----------|-------------------|
| crm | INT | 4 bytes | NOT NULL | Chave primária. Número do CRM |
| nome | VARCHAR | 40 bytes | NOT NULL | Nome completo do médico |
| especialidade | VARCHAR | 20 bytes | NULL | Especialidade médica |

**Índices**:
- **Clustered Index**: `PK_medico` (crm) - Criado automaticamente pela PRIMARY KEY

**Estimativa de Armazenamento**:
- Tamanho médio por registro: ~68 bytes
- Com 100 médicos: ~6.8 KB
- Com 1000 médicos: ~68 KB

### 3.3. Tabela: exame

**Objetivo**: Catalogar os tipos de exames disponíveis na clínica.

**Estrutura Física**:

```sql
CREATE TABLE exame (
    codigo INT NOT NULL,
    descricao VARCHAR(20) NOT NULL,
    valor MONEY NULL,
    CONSTRAINT PK_exame PRIMARY KEY (codigo)
);
```

**Detalhamento dos Campos**:

| Campo | Tipo | Tamanho | Nullable | Descrição Técnica |
|-------|------|---------|----------|-------------------|
| codigo | INT | 4 bytes | NOT NULL | Chave primária. Código numérico do exame |
| descricao | VARCHAR | 20 bytes | NOT NULL | Descrição do exame |
| valor | MONEY | 8 bytes | NULL | Valor monetário (precisão de 19,4 dígitos) |

**Índices**:
- **Clustered Index**: `PK_exame` (codigo) - Criado automaticamente pela PRIMARY KEY

**Estimativa de Armazenamento**:
- Tamanho médio por registro: ~36 bytes
- Com 50 exames: ~1.8 KB
- Com 500 exames: ~18 KB

### 3.4. Tabela: consulta

**Objetivo**: Registrar todas as consultas médicas realizadas.

**Estrutura Física**:

```sql
CREATE TABLE consulta (
    numero_consulta INT NOT NULL IDENTITY(1000, 1),
    data_consulta DATE NULL,
    horario_consulta TIME NULL,
    fk_paciente_cpf VARCHAR(14) NOT NULL,
    fk_medico_crm INT NOT NULL,
    CONSTRAINT PK_consulta PRIMARY KEY (numero_consulta)
);
```

**Detalhamento dos Campos**:

| Campo | Tipo | Tamanho | Nullable | Descrição Técnica |
|-------|------|---------|----------|-------------------|
| numero_consulta | INT | 4 bytes | NOT NULL | Chave primária. IDENTITY iniciando em 1000, incremento 1 |
| data_consulta | DATE | 3 bytes | NULL | Data da consulta (formato YYYY-MM-DD) |
| horario_consulta | TIME | 5 bytes | NULL | Horário da consulta (formato HH:MM:SS) |
| fk_paciente_cpf | VARCHAR | 14 bytes | NOT NULL | Chave estrangeira para paciente.cpf |
| fk_medico_crm | INT | 4 bytes | NOT NULL | Chave estrangeira para medico.crm |

**Índices**:
- **Clustered Index**: `PK_consulta` (numero_consulta)
- **Non-Clustered Index**: `FK_consulta_paciente` (fk_paciente_cpf) - Criado automaticamente pela FOREIGN KEY
- **Non-Clustered Index**: `FK_consulta_medico` (fk_medico_crm) - Criado automaticamente pela FOREIGN KEY

**Estimativa de Armazenamento**:
- Tamanho médio por registro: ~30 bytes
- Com 1000 consultas: ~30 KB
- Com 100000 consultas: ~3 MB

### 3.5. Tabela: pedido_exame

**Objetivo**: Registrar os pedidos de exames solicitados durante as consultas.

**Estrutura Física**:

```sql
CREATE TABLE pedido_exame (
    numero_pedido INT NOT NULL IDENTITY(2000, 1),
    resultado VARCHAR(10) NULL,
    data_pedido DATE NULL,
    fk_consulta_numero_consulta INT NOT NULL,
    fk_exame_codigo INT NOT NULL,
    CONSTRAINT PK_pedido_exame PRIMARY KEY (numero_pedido)
);
```

**Detalhamento dos Campos**:

| Campo | Tipo | Tamanho | Nullable | Descrição Técnica |
|-------|------|---------|----------|-------------------|
| numero_pedido | INT | 4 bytes | NOT NULL | Chave primária. IDENTITY iniciando em 2000, incremento 1 |
| resultado | VARCHAR | 10 bytes | NULL | Resultado do exame (ex: Normal, Alterado) |
| data_pedido | DATE | 3 bytes | NULL | Data do pedido/realização |
| fk_consulta_numero_consulta | INT | 4 bytes | NOT NULL | Chave estrangeira para consulta.numero_consulta |
| fk_exame_codigo | INT | 4 bytes | NOT NULL | Chave estrangeira para exame.codigo |

**Índices**:
- **Clustered Index**: `PK_pedido_exame` (numero_pedido)
- **Non-Clustered Index**: `FK_pedido_exame_consulta` (fk_consulta_numero_consulta) - Criado automaticamente pela FOREIGN KEY
- **Non-Clustered Index**: `FK_pedido_exame_exame` (fk_exame_codigo) - Criado automaticamente pela FOREIGN KEY

**Estimativa de Armazenamento**:
- Tamanho médio por registro: ~25 bytes
- Com 1000 pedidos: ~25 KB
- Com 100000 pedidos: ~2.5 MB

## 4. Relacionamentos e Integridade Referencial

### 4.1. Constraints de Chave Estrangeira

| Constraint | Tabela | Coluna FK | Tabela Referenciada | Coluna Referenciada | Ação DELETE |
|------------|--------|-----------|---------------------|---------------------|-------------|
| FK_consulta_paciente | consulta | fk_paciente_cpf | paciente | cpf | CASCADE |
| FK_consulta_medico | consulta | fk_medico_crm | medico | crm | CASCADE |
| FK_pedido_exame_consulta | pedido_exame | fk_consulta_numero_consulta | consulta | numero_consulta | CASCADE |
| FK_pedido_exame_exame | pedido_exame | fk_exame_codigo | exame | codigo | CASCADE |

### 4.2. Comportamento CASCADE

Todas as foreign keys utilizam `ON DELETE CASCADE`, o que significa:

- Ao excluir um **paciente**: Todas suas consultas são excluídas automaticamente, e consequentemente todos os pedidos de exames relacionados
- Ao excluir um **médico**: Todas suas consultas são excluídas automaticamente, e consequentemente todos os pedidos de exames relacionados
- Ao excluir uma **consulta**: Todos os pedidos de exames relacionados são excluídos automaticamente
- Ao excluir um **exame**: Todos os pedidos de exames relacionados são excluídos automaticamente

## 5. IDENTITY (Auto-incremento)

### 5.1. Tabela: consulta

- **Campo**: `numero_consulta`
- **Seed (Inicial)**: 1000
- **Increment**: 1
- **Tipo**: INT
- **Range**: 1000 até 2.147.483.647

### 5.2. Tabela: pedido_exame

- **Campo**: `numero_pedido`
- **Seed (Inicial)**: 2000
- **Increment**: 1
- **Tipo**: INT
- **Range**: 2000 até 2.147.483.647

## 6. Otimizações e Considerações de Performance

### 6.1. Índices Criados Automaticamente

- Todas as PRIMARY KEYs criam índices clustered automaticamente
- Todas as FOREIGN KEYs criam índices non-clustered automaticamente
- Isso melhora a performance de JOINs e buscas

### 6.2. Recomendações de Índices Adicionais (Opcional)

Para melhorar performance em consultas específicas, podem ser criados:

```sql
-- Índice para buscar consultas por data
CREATE NONCLUSTERED INDEX IX_consulta_data 
ON consulta(data_consulta);

-- Índice para buscar pedidos por data
CREATE NONCLUSTERED INDEX IX_pedido_exame_data 
ON pedido_exame(data_pedido);

-- Índice composto para consultas por paciente e data
CREATE NONCLUSTERED INDEX IX_consulta_paciente_data 
ON consulta(fk_paciente_cpf, data_consulta);
```

### 6.3. Estatísticas

O SQL Server mantém estatísticas automaticamente para otimizar planos de execução de queries.

## 7. Manutenção e Backup

### 7.1. Backup Recomendado

- **Backup Completo**: Diário
- **Backup Diferencial**: A cada 6 horas (se houver muitas transações)
- **Backup de Log**: A cada hora (para recuperação point-in-time)

### 7.2. Manutenção Periódica

- **Reorganização de Índices**: Semanal
- **Atualização de Estatísticas**: Diária
- **Verificação de Integridade**: Semanal (DBCC CHECKDB)

## 8. Scripts de Verificação

### 8.1. Verificar Estrutura das Tabelas

```sql
SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
```

### 8.2. Verificar Chaves Estrangeiras

```sql
SELECT 
    fk.name AS ConstraintName,
    OBJECT_NAME(fk.parent_object_id) AS TableName,
    COL_NAME(fc.parent_object_id, fc.parent_column_id) AS ColumnName,
    OBJECT_NAME(fk.referenced_object_id) AS ReferencedTable,
    COL_NAME(fc.referenced_object_id, fc.referenced_column_id) AS ReferencedColumn
FROM sys.foreign_keys AS fk
INNER JOIN sys.foreign_key_columns AS fc
ON fk.object_id = fc.constraint_object_id
ORDER BY TableName;
```

### 8.3. Verificar Espaço Utilizado

```sql
EXEC sp_spaceused 'paciente';
EXEC sp_spaceused 'medico';
EXEC sp_spaceused 'exame';
EXEC sp_spaceused 'consulta';
EXEC sp_spaceused 'pedido_exame';
```

## 9. Considerações de Segurança

### 9.1. Permissões Recomendadas

- **Usuário de Aplicação**: SELECT, INSERT, UPDATE nas tabelas de dados
- **Usuário Administrativo**: Todas as permissões
- **Usuário de Relatórios**: Apenas SELECT

### 9.2. Validações no Aplicativo

Embora o banco de dados garanta integridade referencial, validações adicionais devem ser feitas na aplicação:

- Validação de formato de CPF
- Validação de formato de telefone
- Validação de datas (não permitir datas futuras para consultas passadas)
- Validação de valores monetários (não permitir valores negativos)

## 10. Escalabilidade

### 10.1. Capacidade Estimada

- **Pacientes**: Suporta milhões de registros
- **Consultas**: Suporta milhões de registros
- **Pedidos de Exame**: Suporta milhões de registros

### 10.2. Considerações para Crescimento

- Para volumes muito grandes, considerar particionamento de tabelas
- Implementar arquivamento de dados antigos
- Considerar índices adicionais conforme necessidade de consultas

