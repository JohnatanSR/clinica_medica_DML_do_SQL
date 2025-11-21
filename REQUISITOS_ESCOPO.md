# Requisitos e Escopo do Projeto - Clínica Médica

## 1. Objetivo do Projeto

Desenvolver um sistema de banco de dados para gerenciar as operações de uma clínica médica, permitindo o controle de pacientes, médicos, consultas e exames realizados.

## 2. Escopo do Projeto

### 2.1. Entidades Principais

O sistema deve gerenciar as seguintes entidades:

1. **PACIENTE**: Armazenar informações dos pacientes da clínica
2. **MÉDICO**: Cadastrar médicos e suas especialidades
3. **EXAME**: Catalogar os tipos de exames disponíveis na clínica
4. **CONSULTA**: Registrar as consultas médicas realizadas
5. **PEDIDO_EXAME**: Gerenciar os pedidos de exames solicitados durante as consultas

### 2.2. Funcionalidades Requeridas

- Cadastro de pacientes com informações pessoais e de plano de saúde
- Cadastro de médicos com CRM e especialidade
- Cadastro de tipos de exames disponíveis
- Registro de consultas médicas vinculando paciente e médico
- Registro de pedidos de exames vinculados às consultas
- Consulta de histórico de pacientes
- Consulta de histórico de médicos
- Relacionamento entre consultas e exames solicitados

### 2.3. Regras de Negócio

1. **Paciente**:
   - Cada paciente é identificado unicamente pelo CPF
   - Um paciente pode ter múltiplas consultas
   - Um paciente pode ter múltiplos pedidos de exames (através das consultas)

2. **Médico**:
   - Cada médico é identificado unicamente pelo CRM
   - Um médico pode realizar múltiplas consultas
   - Um médico pode ter diferentes especialidades (considerando que um CRM pode ter uma especialidade principal)

3. **Consulta**:
   - Cada consulta possui um número único gerado automaticamente (inicia em 1000)
   - Uma consulta pertence a um único paciente
   - Uma consulta é realizada por um único médico
   - Uma consulta pode gerar múltiplos pedidos de exames

4. **Exame**:
   - Cada exame possui um código único
   - Um exame pode aparecer em múltiplos pedidos
   - Cada exame possui um valor associado

5. **Pedido de Exame**:
   - Cada pedido possui um número único gerado automaticamente (inicia em 2000)
   - Um pedido pertence a uma única consulta
   - Um pedido refere-se a um único tipo de exame
   - Um pedido possui resultado e data de realização

### 2.4. Integridade Referencial

- Todas as chaves estrangeiras devem manter a integridade referencial
- Exclusão em cascata (CASCADE) para garantir consistência dos dados
- Não permitir inserção de registros órfãos (sem referência válida)

## 3. Requisitos Técnicos

### 3.1. Banco de Dados

- Sistema de Gerenciamento: SQL Server
- Linguagem: SQL (DDL e DML)
- Normalização: Pelo menos até 3ª Forma Normal (3FN)

### 3.2. Modelagem

- **Modelo Conceitual**: Identificação de entidades, atributos e relacionamentos
- **Modelo Lógico**: Diagrama MER/DER com chaves primárias e estrangeiras
- **Modelo Físico**: Implementação em SQL Server com DDL

### 3.3. Documentação

- Documentação do modelo conceitual
- Diagrama MER/DER do modelo lógico
- Scripts DDL para criação do banco e tabelas
- Scripts DML para manipulação de dados
- Documentação do modelo físico

## 4. Limitações e Exclusões do Escopo

- Não inclui sistema de agendamento de consultas
- Não inclui controle financeiro detalhado
- Não inclui prontuário eletrônico completo
- Não inclui interface gráfica (apenas banco de dados)
- Não inclui autenticação e controle de acesso
- Não inclui relatórios complexos

## 5. Entregáveis

1. Documento de Requisitos e Escopo (este documento)
2. Modelo Conceitual documentado
3. Modelo Lógico com diagrama MER/DER
4. Script DDL para criação do banco de dados
5. Script DML para manipulação de dados
6. Documentação do modelo físico
7. README com instruções de uso

## 6. Critérios de Sucesso

- Banco de dados criado e funcionando corretamente
- Todas as tabelas criadas com integridade referencial
- Relacionamentos corretamente implementados
- Dados de exemplo inseridos e validados
- Documentação completa e clara
- Modelo normalizado e sem redundâncias

