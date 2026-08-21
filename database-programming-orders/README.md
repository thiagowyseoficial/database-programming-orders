# Programação de Banco de Dados: Pedidos

Exercícios em PostgreSQL e PL/pgSQL que implementam progressivamente uma base de pedidos, procedures armazenadas, relatórios de vendas, registros de auditoria e regras de negócio no banco de dados.

## Visão geral

O projeto foi desenvolvido para a disciplina de **Banco de Dados II**, durante a graduação em Ciência da Computação. Os quatro scripts apresentam um estudo incremental de programação no servidor de banco de dados: o primeiro cria o modelo de dados, o segundo produz um relatório agregado e os dois últimos comparam diferentes organizações de triggers.

## Problema e objetivo

O objetivo é administrar um fluxo simplificado de pedidos diretamente no PostgreSQL e explorar o uso de procedures e triggers para:

- registrar pedidos de forma consistente;
- resumir vendas processadas dentro de um intervalo de datas;
- registrar inserções e alterações relevantes de status em uma tabela de auditoria;
- impedir a exclusão de pedidos cujo status não seja `Pendente`;
- comparar triggers específicas por operação com uma função de trigger unificada.

## Scripts e funcionalidades

| Script | Objetivo | Principais funcionalidades |
| --- | --- | --- |
| [`01-schema-and-order-procedure.sql`](./01-schema-and-order-procedure.sql) | Esquema e dados de exemplo | Cria `pedidos`, insere pedidos de exemplo, define `registrar_pedido` e demonstra a chamada da procedure. |
| [`02-monthly-sales-report.sql`](./02-monthly-sales-report.sql) | Relatório de vendas | Agrupa pedidos que não estejam cancelados ou pendentes por cliente, ano e mês, dentro de um intervalo informado. |
| [`03-operation-specific-triggers.sql`](./03-operation-specific-triggers.sql) | Triggers separadas | Utiliza funções e triggers individuais para auditar inserções, alterações de status e validar exclusões. |
| [`04-unified-audit-trigger.sql`](./04-unified-audit-trigger.sql) | Trigger unificada | Utiliza `TG_OP` em uma única função compartilhada pelas triggers de inserção, atualização e exclusão, incluindo auditoria das exclusões permitidas. |

## Tecnologias utilizadas

- PostgreSQL
- SQL
- PL/pgSQL

## Conceitos acadêmicos aplicados

- Tabelas relacionais, chaves primárias e tipos de dados
- Linguagem de definição de dados (DDL) e linguagem de manipulação de dados (DML)
- Procedures armazenadas e variáveis locais
- Agregação com `SUM`, `GROUP BY`, extração de datas e ordenação
- Triggers `BEFORE` e `AFTER` no nível de linha
- Contexto de triggers por meio de `NEW`, `OLD` e `TG_OP`
- Tabelas de auditoria e regras de negócio aplicadas pelo banco
- Estruturas condicionais e iteração de registros em PL/pgSQL

## Como executar

### Pré-requisitos

- PostgreSQL com o cliente de linha de comando `psql`, ou um cliente compatível como o pgAdmin
- Permissão para criar tabelas, procedures, funções e triggers

### 1. Criar um banco de dados

```bash
createdb academic_orders
```

### 2. Criar o esquema e carregar os dados de exemplo

A partir da raiz do repositório:

```bash
psql -d academic_orders -f database-programming-orders/01-schema-and-order-procedure.sql
```

### 3. Executar o relatório de vendas

```bash
psql -d academic_orders -f database-programming-orders/02-monthly-sales-report.sql
```

### 4. Avaliar uma implementação de triggers

O terceiro e o quarto scripts são implementações alternativas das mesmas regras de auditoria. Execute somente um deles em um banco preparado do zero.

Funções e triggers separadas:

```bash
psql -d academic_orders -f database-programming-orders/03-operation-specific-triggers.sql
```

Ou recrie o banco e avalie a implementação unificada:

```bash
dropdb academic_orders
createdb academic_orders
psql -d academic_orders -f database-programming-orders/01-schema-and-order-procedure.sql
psql -d academic_orders -f database-programming-orders/04-unified-audit-trigger.sql
```

> Os scripts incluem instruções de demonstração que inserem, atualizam, excluem e consultam registros. Utilize um banco de estudos descartável, não um ambiente de produção.

## Aprendizados e desafios

O trabalho explora como comportamentos podem ser aproximados dos dados sem perder a rastreabilidade e a consistência das operações. Um dos principais desafios de projeto é selecionar o momento correto da trigger: registros de auditoria que dependem de identificadores gerados utilizam `AFTER`, enquanto a validação de exclusão utiliza `BEFORE` para permitir o cancelamento da operação. O quarto exercício também demonstra a diferença entre pequenas funções específicas por operação e uma função centralizada que utiliza `TG_OP`.

Outro aprendizado importante é o isolamento da execução. Os dois exercícios de triggers não devem ser instalados simultaneamente, pois observam as mesmas operações e teriam comportamentos sobrepostos. Tratá-los como implementações alternativas torna mais clara a comparação entre as abordagens.

## Imagens e demonstrações

O projeto original não possui capturas de tela ou demonstrações gravadas. Os scripts contêm instruções de teste executáveis, e os avisos e consultas `SELECT` finais oferecem uma demonstração textual no PostgreSQL.

