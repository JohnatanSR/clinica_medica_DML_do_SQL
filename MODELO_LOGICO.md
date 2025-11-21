# Modelo Lógico - Clínica Médica

## 1. Introdução

O modelo lógico representa a estrutura do banco de dados de forma detalhada, incluindo todas as tabelas, seus atributos, tipos de dados, chaves primárias, chaves estrangeiras e relacionamentos. Este modelo serve como base para a implementação física no SQL Server.

## 2. Diagrama Entidade-Relacionamento (MER/DER)

### 2.1. Diagrama Completo

```
                    ┌─────────────────────────────┐
                    │        PACIENTE             │
                    ├─────────────────────────────┤
                    │ CPF (PK) VARCHAR(14)        │
                    │ nome VARCHAR(40)             │
                    │ telefone VARCHAR(14)         │
                    │ numero_plano INT             │
                    │ tipo_plano VARCHAR(20)       │
                    └──────────────┬──────────────┘
                                   │
                                   │ 1
                                   │
                                   │ possui
                                   │
                                   │ N
                    ┌──────────────▼──────────────┐
                    │        CONSULTA             │
                    ├─────────────────────────────┤
                    │ numero_consulta (PK)         │
                    │   INT IDENTITY(1000,1)      │
                    │ data_consulta DATE           │
                    │ horario_consulta TIME        │
                    │ fk_paciente_cpf (FK)         │
                    │   VARCHAR(14)                │
                    │ fk_medico_crm (FK)           │
                    │   INT                        │
                    └──────┬──────────────┬────────┘
                           │              │
                           │ 1            │ 1
                           │              │
                           │ gera          │ realiza
                           │              │
                           │ N            │ N
        ┌──────────────────▼──┐          │
        │   PEDIDO_EXAME      │          │
        ├─────────────────────┤          │
        │ numero_pedido (PK)  │          │
        │   INT IDENTITY(2000,1)│        │
        │ resultado VARCHAR(10)│          │
        │ data_pedido DATE     │          │
        │ fk_consulta_numero   │          │
        │   _consulta (FK) INT │          │
        │ fk_exame_codigo (FK) │          │
        │   INT                 │          │
        └──────────┬───────────┘          │
                   │                      │
                   │ N                    │
                   │                      │
                   │ refere-se a          │
                   │                      │
        ┌──────────▼───────────┐          │
        │       EXAME          │          │
        ├──────────────────────┤          │
        │ codigo (PK) INT      │          │
        │ descricao VARCHAR(20)│          │
        │ valor MONEY          │          │
        └──────────────────────┘          │
                                           │
                    ┌──────────────────────┘
                    │
        ┌───────────▼───────────┐
        │       MÉDICO          │
        ├───────────────────────┤
        │ CRM (PK) INT           │
        │ nome VARCHAR(40)       │
        │ especialidade VARCHAR(20)│
        └───────────────────────┘
```

### 2.2. Legenda do Diagrama

- **PK**: Chave Primária (Primary Key)
- **FK**: Chave Estrangeira (Foreign Key)
- **IDENTITY**: Campo com auto-incremento
- **1**: Um (lado "um" do relacionamento)
- **N**: Muitos (lado "muitos" do relacionamento)

## 3. Relacionamentos Detalhados

### 3.1. PACIENTE → CONSULTA (1:N)

**Cardinalidade**: Um para Muitos

**Descrição**: 
- Um paciente pode ter várias consultas ao longo do tempo
   - Uma consulta pertence a um único paciente

**Chave Estrangeira**: 
- `consulta.fk_paciente_cpf` → `paciente.cpf`
- Tipo: VARCHAR(14)
- Constraint: `ON DELETE CASCADE`

**Regras de Negócio**:
- Não é possível criar uma consulta sem um paciente válido
- Ao excluir um paciente, todas suas consultas são excluídas automaticamente

### 3.2. MÉDICO → CONSULTA (1:N)

**Cardinalidade**: Um para Muitos

**Descrição**:
   - Um médico pode realizar várias consultas
   - Uma consulta é realizada por um único médico

**Chave Estrangeira**:
- `consulta.fk_medico_crm` → `medico.crm`
- Tipo: INT
- Constraint: `ON DELETE CASCADE`

**Regras de Negócio**:
- Não é possível criar uma consulta sem um médico válido
- Ao excluir um médico, todas suas consultas são excluídas automaticamente

### 3.3. CONSULTA → PEDIDO_EXAME (1:N)

**Cardinalidade**: Um para Muitos

**Descrição**:
- Uma consulta pode gerar vários pedidos de exames
   - Um pedido de exame pertence a uma única consulta

**Chave Estrangeira**:
- `pedido_exame.fk_consulta_numero_consulta` → `consulta.numero_consulta`
- Tipo: INT
- Constraint: `ON DELETE CASCADE`

**Regras de Negócio**:
- Não é possível criar um pedido de exame sem uma consulta válida
- Ao excluir uma consulta, todos os pedidos de exames relacionados são excluídos automaticamente

### 3.4. EXAME → PEDIDO_EXAME (1:N)

**Cardinalidade**: Um para Muitos

**Descrição**:
- Um tipo de exame pode aparecer em vários pedidos
- Um pedido de exame refere-se a um único tipo de exame

**Chave Estrangeira**:
- `pedido_exame.fk_exame_codigo` → `exame.codigo`
- Tipo: INT
- Constraint: `ON DELETE CASCADE`

**Regras de Negócio**:
- Não é possível criar um pedido de exame sem um tipo de exame válido
- Ao excluir um exame, todos os pedidos relacionados são excluídos automaticamente

## 4. Estrutura Detalhada das Tabelas

### 4.1. Tabela: PACIENTE

| Atributo | Tipo | Tamanho | Restrições | Descrição |
|----------|------|---------|------------|-----------|
| **cpf** | VARCHAR | 14 | PRIMARY KEY, NOT NULL | CPF do paciente (formato: XXX.XXX.XXX-XX) |
| nome | VARCHAR | 40 | NOT NULL | Nome completo do paciente |
| telefone | VARCHAR | 14 | NULL | Telefone de contato (formato: (XX) XXXXX-XXXX) |
| numero_plano | INT | - | NULL | Número do plano de saúde |
| tipo_plano | VARCHAR | 20 | NULL | Tipo do plano (ex: Básico, Premium, VIP) |

**Observações**:
- CPF é a chave primária e identificador único
- Permite armazenar pacientes sem plano de saúde (campos NULL)

### 4.2. Tabela: MÉDICO

| Atributo | Tipo | Tamanho | Restrições | Descrição |
|----------|------|---------|------------|-----------|
| **crm** | INT | - | PRIMARY KEY, NOT NULL | Número de registro no CRM |
| nome | VARCHAR | 40 | NOT NULL | Nome completo do médico |
| especialidade | VARCHAR | 20 | NULL | Área de atuação (ex: Cardiologia, Pediatria) |

**Observações**:
- CRM é a chave primária e identificador único
- Um médico pode ter apenas uma especialidade principal registrada

### 4.3. Tabela: EXAME

| Atributo | Tipo | Tamanho | Restrições | Descrição |
|----------|------|---------|------------|-----------|
| **codigo** | INT | - | PRIMARY KEY, NOT NULL | Código numérico do exame |
| descricao | VARCHAR | 20 | NOT NULL | Nome ou descrição do exame |
| valor | MONEY | - | NULL | Valor do exame em moeda |

**Observações**:
- Código é a chave primária e identificador único
- Valor pode ser NULL se não estiver definido

### 4.4. Tabela: CONSULTA

| Atributo | Tipo | Tamanho | Restrições | Descrição |
|----------|------|---------|------------|-----------|
| **numero_consulta** | INT | - | PRIMARY KEY, IDENTITY(1000,1), NOT NULL | Número único da consulta (inicia em 1000) |
| data_consulta | DATE | - | NULL | Data da consulta |
| horario_consulta | TIME | - | NULL | Horário da consulta |
| fk_paciente_cpf | VARCHAR | 14 | FOREIGN KEY, NOT NULL | Referência ao CPF do paciente |
| fk_medico_crm | INT | - | FOREIGN KEY, NOT NULL | Referência ao CRM do médico |

**Observações**:
- Número da consulta é gerado automaticamente (IDENTITY)
- Inicia em 1000 e incrementa de 1 em 1
- Ambas as chaves estrangeiras são obrigatórias (NOT NULL)

### 4.5. Tabela: PEDIDO_EXAME

| Atributo | Tipo | Tamanho | Restrições | Descrição |
|----------|------|---------|------------|-----------|
| **numero_pedido** | INT | - | PRIMARY KEY, IDENTITY(2000,1), NOT NULL | Número único do pedido (inicia em 2000) |
| resultado | VARCHAR | 10 | NULL | Resultado do exame (ex: Normal, Alterado) |
| data_pedido | DATE | - | NULL | Data do pedido/realização do exame |
| fk_consulta_numero_consulta | INT | - | FOREIGN KEY, NOT NULL | Referência ao número da consulta |
| fk_exame_codigo | INT | - | FOREIGN KEY, NOT NULL | Referência ao código do exame |

**Observações**:
- Número do pedido é gerado automaticamente (IDENTITY)
- Inicia em 2000 e incrementa de 1 em 1
- Ambas as chaves estrangeiras são obrigatórias (NOT NULL)

## 5. Chaves e Índices

### 5.1. Chaves Primárias (Primary Keys)

- `paciente.cpf` - Identifica unicamente cada paciente
- `medico.crm` - Identifica unicamente cada médico
- `exame.codigo` - Identifica unicamente cada tipo de exame
- `consulta.numero_consulta` - Identifica unicamente cada consulta
- `pedido_exame.numero_pedido` - Identifica unicamente cada pedido de exame

### 5.2. Chaves Estrangeiras (Foreign Keys)

1. `consulta.fk_paciente_cpf` → `paciente.cpf`
   - Constraint: `FK_consulta_1`
   - Ação: `ON DELETE CASCADE`

2. `consulta.fk_medico_crm` → `medico.crm`
   - Constraint: `FK_consulta_2`
   - Ação: `ON DELETE CASCADE`

3. `pedido_exame.fk_consulta_numero_consulta` → `consulta.numero_consulta`
   - Constraint: `FK_pedido_exame_1`
   - Ação: `ON DELETE CASCADE`

4. `pedido_exame.fk_exame_codigo` → `exame.codigo`
   - Constraint: `FK_pedido_exame_2`
   - Ação: `ON DELETE CASCADE`

## 6. Normalização

O modelo está normalizado seguindo as formas normais:

- **1ª Forma Normal (1FN)**: ✅ Todos os atributos são atômicos
- **2ª Forma Normal (2FN)**: ✅ Todos os atributos não-chave dependem completamente da chave primária
- **3ª Forma Normal (3FN)**: ✅ Não há dependências transitivas entre atributos não-chave

## 7. Integridade Referencial

- Todas as foreign keys possuem constraint `ON DELETE CASCADE`
- Isso garante que ao excluir um registro pai, todos os registros filhos são automaticamente excluídos
- Previne a existência de registros órfãos no banco de dados

## 8. Observações Importantes

- **IDENTITY**: As tabelas `consulta` e `pedido_exame` usam IDENTITY para geração automática de chaves primárias
- **CASCADE**: Todas as exclusões em cascata garantem integridade referencial
- **Tipos de Dados**: Escolhidos para otimizar armazenamento e garantir compatibilidade
- **Validações**: Alguns campos permitem NULL para flexibilidade, mas chaves primárias e estrangeiras são obrigatórias

