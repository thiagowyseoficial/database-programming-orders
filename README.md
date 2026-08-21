# Portfólio Acadêmico de Ciência da Computação

Projetos acadêmicos desenvolvidos por **Thiago Wyse** durante a graduação em **Ciência da Computação**.

Este repositório apresenta trabalhos selecionados da graduação como um portfólio técnico objetivo. A proposta é demonstrar experiência prática com desenvolvimento de software, bancos de dados, resolução de problemas e aplicação de conceitos da computação. Os projetos permanecem próximos de suas implementações acadêmicas originais, com melhorias de organização e documentação para facilitar a análise e a execução.

## Projetos

| Projeto | Descrição | Disciplina | Tecnologias | Detalhes |
| --- | --- | --- | --- | --- |
| [Programação de Banco de Dados: Pedidos](./database-programming-orders/) | Exercícios em PostgreSQL sobre cadastro de pedidos, relatório de vendas, auditoria e regras de negócio implementadas com procedures e triggers. | Banco de Dados II | PostgreSQL, SQL, PL/pgSQL | [Ver projeto](./database-programming-orders/README.md) |

## Competências demonstradas

- Modelagem relacional e manipulação de dados
- Consultas SQL com filtros, agrupamentos e agregações
- Procedures armazenadas e funções de banco de dados
- Auditoria com triggers e aplicação de regras de negócio
- Refatoração incremental de lógica no banco de dados
- Documentação técnica e instruções reproduzíveis de execução
- Análise e resolução de problemas acadêmicos de programação

## Execução geral

Cada projeto possui um README próprio com pré-requisitos, ordem de execução e observações relevantes sobre a implementação. Para o projeto de banco de dados, instale o PostgreSQL e execute os scripts com `psql` ou com um cliente administrativo compatível, como o pgAdmin.

Exemplo a partir da raiz do repositório:

```bash
createdb academic_orders
psql -d academic_orders -f database-programming-orders/01-schema-and-order-procedure.sql
```

Continue com os comandos documentados no [README do projeto](./database-programming-orders/README.md).

## Sobre este repositório

Estes projetos foram desenvolvidos durante minha graduação em Ciência da Computação. Eles registram meu processo de aprendizagem e demonstram como apliquei conceitos acadêmicos em implementações funcionais. O código original foi preservado sempre que possível; as melhorias posteriores concentram-se na organização e na apresentação como portfólio.

## Contato

- LinkedIn: [linkedin.com/in/thiago-wyse](https://www.linkedin.com/in/thiago-wyse)
- GitHub: [github.com/thiagowyseoficial](https://github.com/thiagowyseoficial/)

