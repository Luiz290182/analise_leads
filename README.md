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

Análise de Leads (SQL)

Análise do perfil dos leads de um funil de vendas, feita em SQL (PostgreSQL).

Projeto de estudo, feito a partir de um curso de SQL. Os dados são de um banco de exercícios de uma concessionária de veículos, e não de uma empresa real. As tabelas do banco não estão incluídas neste repositório.

Objetivo

Entender quem são os leads da base de clientes, a partir do gênero e do status profissional.

Análises

Todas as consultas estão em sql/leads_analises.sql.

1. Gênero dos leads

Conta quantos leads são homens e quantas são mulheres. O gênero não existe na tabela de clientes, então é obtido cruzando o primeiro nome do lead com uma tabela de nomes do IBGE (temp_tables.ibge_genders), por meio de um LEFT JOIN.

Observação sobre os dados: o gênero é uma estimativa feita pelo primeiro nome, e não uma informação dada pelo cliente. Leads cujo nome não aparece na tabela do IBGE ficam sem classificação.

2. Status profissional dos leads

Mostra a participação de cada status profissional na base de leads. Usa CASE para traduzir os valores para o português e uma subconsulta com o total de clientes para calcular a proporção de cada grupo.

Leads por status profissional

Status profissional	Leads (%)
CLT	64,9
Outros	9,0
Empresário	7,5
Autônomo	7,2
Freelancer	5,3
Aposentado	4,3
Funcionário público	1,7
Estudante	0,0*

Luiz Armando dos Anjos | [GitHub](https://github.com/Luiz290182) | [LinkedIn](https://www.linkedin.com/in/luiz-armando-9692011b7/)
