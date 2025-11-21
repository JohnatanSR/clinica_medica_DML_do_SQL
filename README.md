# Projeto Clínica Médica - Banco de Dados

## Descrição
Sistema completo de gerenciamento de banco de dados para uma clínica médica, incluindo pacientes, médicos, consultas, exames e pedidos de exame. O projeto contempla toda a modelagem desde o nível conceitual até a implementação física.

## Estrutura do Projeto

### Arquivos Principais
- `clinica_medica.sql` - Script DDL completo (criação do banco e tabelas)
- `manipulacao_dados.sql` - Script DML (INSERT, UPDATE, DELETE)
- `REQUISITOS_ESCOPO.md` - Documentação de requisitos e escopo do projeto
- `MODELO_CONCEITUAL.md` - Documentação do modelo conceitual
- `MODELO_LOGICO.md` - Documentação do modelo lógico com diagrama MER/DER completo
- `MODELO_FISICO.md` - Documentação detalhada do modelo físico
- `IMPORTANCIA_MER_DER.md` - Explicação sobre a importância do MER/DER para o sucesso do projeto

## Modelo de Dados

### Entidades Principais
1. **PACIENTE** - Dados dos pacientes
2. **MÉDICO** - Dados dos médicos
3. **EXAME** - Tipos de exames disponíveis
4. **CONSULTA** - Registro de consultas médicas
5. **PEDIDO_EXAME** - Pedidos de exames realizados

### Relacionamentos
- Paciente 1:N Consulta
- Médico 1:N Consulta
- Consulta 1:N Pedido_Exame
- Exame 1:N Pedido_Exame

## Como Executar

### 1. Criar o Banco de Dados
```sql
-- Execute o arquivo clinica_medica.sql no SQL Server Management Studio
```

### 2. Inserir Dados
```sql
-- Execute o arquivo manipulacao_dados.sql
-- Ou execute apenas a seção de INSERT
```

### 3. Verificar Dados
```sql
-- Use as consultas de verificação no final do arquivo manipulacao_dados.sql
```

## Observações Importantes

- Todas as foreign keys têm `ON DELETE CASCADE` configurado
- As tabelas `consulta` e `pedido_exame` usam IDENTITY para chaves primárias
- O número de consulta inicia em 1000
- O número de pedido inicia em 2000

## Modelagem de Dados

### Modelo Conceitual
O modelo conceitual identifica as entidades principais do domínio:
- **Entidades**: Paciente, Médico, Exame, Consulta, Pedido_Exame
- **Atributos**: Características de cada entidade
- **Relacionamentos**: Como as entidades se relacionam entre si

**Documentação completa**: Ver `MODELO_CONCEITUAL.md`

### Modelo Lógico (MER/DER)
O modelo lógico detalha a estrutura do banco de dados:
- **Diagrama ER completo**: Representação gráfica de todas as entidades e relacionamentos
- **Chaves Primárias**: Identificadores únicos de cada tabela
- **Chaves Estrangeiras**: Relacionamentos entre tabelas
- **Cardinalidades**: 1:N (Um para Muitos) em todos os relacionamentos
- **Normalização**: 3ª Forma Normal (3FN)

**Documentação completa**: Ver `MODELO_LOGICO.md`

### Modelo Físico
O modelo físico representa a implementação real no SQL Server:
- **Tipos de Dados**: Especificações técnicas de cada campo
- **Constraints**: Chaves primárias, estrangeiras e validações
- **Índices**: Otimizações de performance
- **IDENTITY**: Auto-incremento para chaves primárias
- **CASCADE**: Integridade referencial com exclusão em cascata

**Documentação completa**: Ver `MODELO_FISICO.md`

## Conceitos Aplicados

- **Modelagem Conceitual**: Identificação das entidades, atributos e relacionamentos do domínio
- **Modelagem Lógica**: Diagrama MER/DER completo com especificação de chaves e relacionamentos
- **Modelagem Física**: Implementação em SQL Server com DDL otimizado
- **Integridade Referencial**: Foreign keys com ON DELETE CASCADE
- **Normalização**: Estrutura normalizada até 3ª Forma Normal (3FN)
- **DDL (Data Definition Language)**: Criação de banco, tabelas e constraints
- **DML (Data Manipulation Language)**: Inserção, atualização e exclusão de dados

## Estrutura de Relacionamentos

```
PACIENTE (1) ────< (N) CONSULTA (N) >─── (1) MÉDICO
                         │
                         │ (1)
                         │
                         │ (N)
                         ▼
                  PEDIDO_EXAME (N) >─── (1) EXAME
```

## Requisitos e Escopo

Para entender completamente os requisitos do projeto, objetivos e limitações, consulte o documento `REQUISITOS_ESCOPO.md`.

