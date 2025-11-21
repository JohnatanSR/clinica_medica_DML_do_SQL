# Modelo Conceitual - Clínica Médica

## 1. Introdução

O modelo conceitual representa a visão abstrata do domínio do problema, identificando as entidades principais, seus atributos e os relacionamentos entre elas, sem se preocupar com detalhes de implementação.

## 2. Entidades e Atributos

### 2.1. PACIENTE

**Descrição**: Representa uma pessoa que busca atendimento na clínica médica.

**Atributos**:
- **CPF** (Identificador único): Documento de identificação do paciente
- **Nome**: Nome completo do paciente
- **Telefone**: Número de telefone para contato
- **Número do Plano**: Número do plano de saúde do paciente
- **Tipo de Plano**: Categoria do plano (ex: Básico, Premium, etc.)

**Características**:
- CPF é único e obrigatório
- Um paciente pode ter múltiplas consultas ao longo do tempo

### 2.2. MÉDICO

**Descrição**: Representa um profissional médico que atende na clínica.

**Atributos**:
- **CRM** (Identificador único): Número de registro no Conselho Regional de Medicina
- **Nome**: Nome completo do médico
- **Especialidade**: Área de atuação do médico (ex: Cardiologia, Pediatria, etc.)

**Características**:
- CRM é único e obrigatório
- Um médico pode realizar múltiplas consultas

### 2.3. EXAME

**Descrição**: Representa um tipo de exame médico disponível na clínica.

**Atributos**:
- **Código** (Identificador único): Código numérico que identifica o exame
- **Descrição**: Nome ou descrição do exame
- **Valor**: Preço do exame em moeda

**Características**:
- Código é único e obrigatório
- Um exame pode ser solicitado em múltiplas consultas

### 2.4. CONSULTA

**Descrição**: Representa uma consulta médica realizada na clínica.

**Atributos**:
- **Número da Consulta** (Identificador único): Número sequencial gerado automaticamente
- **Data da Consulta**: Data em que a consulta foi realizada
- **Horário da Consulta**: Horário em que a consulta foi realizada
- **Paciente**: Referência ao paciente atendido
- **Médico**: Referência ao médico que realizou a consulta

**Características**:
- Número da consulta é único e gerado automaticamente (inicia em 1000)
- Uma consulta pertence a um único paciente
- Uma consulta é realizada por um único médico
- Uma consulta pode gerar múltiplos pedidos de exames

### 2.5. PEDIDO_EXAME

**Descrição**: Representa um pedido de exame solicitado durante uma consulta.

**Atributos**:
- **Número do Pedido** (Identificador único): Número sequencial gerado automaticamente
- **Resultado**: Resultado do exame (ex: Normal, Alterado, etc.)
- **Data do Pedido**: Data em que o exame foi solicitado/realizado
- **Consulta**: Referência à consulta que gerou o pedido
- **Exame**: Referência ao tipo de exame solicitado

**Características**:
- Número do pedido é único e gerado automaticamente (inicia em 2000)
- Um pedido pertence a uma única consulta
- Um pedido refere-se a um único tipo de exame

## 3. Relacionamentos

### 3.1. PACIENTE ↔ CONSULTA

**Tipo**: Um para Muitos (1:N)

**Descrição**: 
- Um paciente pode ter várias consultas
- Uma consulta pertence a um único paciente

**Cardinalidade**: 
- Paciente (1) → (N) Consulta

**Regras**:
- Quando um paciente é excluído, todas suas consultas são excluídas (CASCADE)
- Não é possível criar uma consulta sem um paciente válido

### 3.2. MÉDICO ↔ CONSULTA

**Tipo**: Um para Muitos (1:N)

**Descrição**:
- Um médico pode realizar várias consultas
- Uma consulta é realizada por um único médico

**Cardinalidade**:
- Médico (1) → (N) Consulta

**Regras**:
- Quando um médico é excluído, todas suas consultas são excluídas (CASCADE)
- Não é possível criar uma consulta sem um médico válido

### 3.3. CONSULTA ↔ PEDIDO_EXAME

**Tipo**: Um para Muitos (1:N)

**Descrição**:
- Uma consulta pode gerar vários pedidos de exames
- Um pedido de exame pertence a uma única consulta

**Cardinalidade**:
- Consulta (1) → (N) Pedido_Exame

**Regras**:
- Quando uma consulta é excluída, todos os pedidos de exames relacionados são excluídos (CASCADE)
- Não é possível criar um pedido de exame sem uma consulta válida

### 3.4. EXAME ↔ PEDIDO_EXAME

**Tipo**: Um para Muitos (1:N)

**Descrição**:
- Um tipo de exame pode aparecer em vários pedidos
- Um pedido de exame refere-se a um único tipo de exame

**Cardinalidade**:
- Exame (1) → (N) Pedido_Exame

**Regras**:
- Quando um exame é excluído, todos os pedidos relacionados são excluídos (CASCADE)
- Não é possível criar um pedido de exame sem um tipo de exame válido

## 4. Diagrama Conceitual Simplificado

```
┌─────────────┐
│  PACIENTE   │
│             │
│ CPF (PK)    │
│ nome        │
│ telefone    │
│ num_plano   │
│ tipo_plano  │
└──────┬──────┘
       │
       │ 1
       │
       │ N
       │
┌──────▼──────┐     1      ┌─────────────┐
│  CONSULTA   │◄───────────┤   MÉDICO    │
│             │            │             │
│ num_cons    │            │ CRM (PK)    │
│ (PK, AUTO)  │            │ nome        │
│ data_cons   │            │ especialid. │
│ hora_cons   │            └─────────────┘
│ fk_paciente │
│ fk_medico   │
└──────┬──────┘
       │
       │ 1
       │
       │ N
       │
┌──────▼──────────┐     1      ┌─────────────┐
│ PEDIDO_EXAME    │◄───────────┤   EXAME     │
│                 │            │             │
│ num_pedido      │            │ codigo (PK) │
│ (PK, AUTO)      │            │ descricao   │
│ resultado       │            │ valor       │
│ data_pedido     │            └─────────────┘
│ fk_consulta     │
│ fk_exame        │
└─────────────────┘
```

## 5. Observações Importantes

### 5.1. Normalização

O modelo segue os princípios de normalização:
- **1ª Forma Normal (1FN)**: Todos os atributos são atômicos
- **2ª Forma Normal (2FN)**: Todos os atributos não-chave dependem completamente da chave primária
- **3ª Forma Normal (3FN)**: Não há dependências transitivas entre atributos não-chave

### 5.2. Integridade

- Todas as entidades possuem identificadores únicos (chaves primárias)
- Relacionamentos são mantidos através de chaves estrangeiras
- Integridade referencial é garantida através de constraints

### 5.3. Escalabilidade

O modelo permite:
- Adicionar novos pacientes, médicos e exames sem impacto
- Registrar histórico completo de consultas
- Rastrear todos os exames solicitados e seus resultados

