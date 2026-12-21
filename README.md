# análise_leads
Análisar e entender quem são os leads da base de clientes

# Análise de Leads (SQL)

Análise do perfil dos leads de um funil de vendas, feita em SQL (PostgreSQL).

> **Projeto de estudo, em desenvolvimento**, feito a partir de um curso de SQL. Os dados são de um banco de exercícios de uma concessionária de veículos, e não de uma empresa real. As tabelas do banco não estão incluídas neste repositório.

## Objetivo

Entender quem são os leads da base de clientes, começando pelo gênero e avançando para outras características.

## Análises

### 1. Gênero dos leads

Conta quantos leads são homens e quantas são mulheres. O gênero não existe na tabela de clientes, então é obtido cruzando o **primeiro nome** do lead com uma tabela de nomes do IBGE (`temp_tables.ibge_genders`), por meio de um `LEFT JOIN`.

Arquivo: [`sql/leads_genero.sql`](sql/leads_genero.sql)

**Observação sobre os dados:** o gênero é uma **estimativa feita pelo primeiro nome**, e não uma informação dada pelo cliente. Leads cujo nome não aparece na tabela do IBGE ficam sem classificação.

## Ferramentas

PostgreSQL e pgAdmin.

## Estrutura do repositório

```
analise-leads/
├── README.md
└── sql/
    └── leads_genero.sql
```

## Autor

Luiz Armando dos Anjos | [GitHub](https://github.com/Luiz290182) | [LinkedIn](https://www.linkedin.com/in/luiz-armando-9692011b7/)
