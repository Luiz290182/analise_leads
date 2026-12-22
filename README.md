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

# Faixa Etária dos Leads (SQL)

Consulta em PostgreSQL que agrupa os leads de uma base de clientes em faixas de idade e calcula a participação de cada faixa.

> **Projeto de estudo**, feito a partir de um curso de SQL. Os dados são de um banco de exercícios de uma concessionária de veículos, e não de uma empresa real. As tabelas do banco não estão incluídas neste repositório.

## Pergunta respondida

Qual a distribuição de idade dos leads da base de clientes?

## Como funciona

A consulta usa:

- `CASE` para classificar cada lead em uma faixa (0-20, 20-40, 40-60, 60-80 e 80+)
- a função `dateiff`, criada durante o curso, para calcular a idade a partir da data de nascimento
- uma subconsulta com o total de clientes, para calcular a proporção de cada faixa
- `GROUP BY` para agrupar por faixa e `ORDER BY` para ordenar o resultado

Arquivo: [`sql/faixa_etaria.sql`](sql/faixa_etaria.sql)

### Função auxiliar

A consulta depende da função `dateiff`, que precisa existir no banco antes de rodar:

```sql
create or replace function dateiff(unidade varchar, data_inicial date, data_final date)
returns integer
language sql

as
$$
	select
		case
			when unidade in('d', 'day', 'days') then (data_final - data_inicial)
			when unidade in('w', 'week', 'weeks') then (data_final - data_inicial)/7
			when unidade in('m', 'month', 'months') then (data_final - data_inicial)/30
			when unidade in('y', 'year', 'years') then (data_final - data_inicial)/365
			end as diferenca
$$;
```

## Resultado

![Leads por faixa etária](docs/grafico_faixa_etaria.png)

| Faixa etária | Leads (%) |
|---|---|
| 20-40 | 41 |
| 40-60 | 34 |
| 60-80 | 21 |
| 80+ | 4 |

Não há leads na faixa de 0 a 20 anos.

**Principal achado:** três em cada quatro leads (75%) têm entre 20 e 60 anos, com maior concentração entre 20 e 40.

## Observações técnicas

- A função calcula anos dividindo a diferença em dias por 365, então a idade é **aproximada** e pode errar em alguns dias por causa dos anos bissextos.
- Leads sem data de nascimento seriam classificados em "80+" pelo `ELSE` do `CASE`, então essa faixa deve ser lida com cuidado.
- A coluna de percentual é gerada como **fração em texto com vírgula decimal** (por exemplo, `0,410`), para o Excel em português reconhecer o número ao colar o resultado. Sem isso, o Excel lê o ponto como separador de milhar e o gráfico sai zerado. No Excel, basta aplicar o formato Porcentagem.

## Ferramentas

PostgreSQL, pgAdmin e Excel.

## Estrutura do repositório

```
faixa-etaria-leads/
├── README.md
├── sql/
│   └── faixa_etaria.sql
└── docs/
    └── grafico_faixa_etaria.png
```

## Autor

Luiz Armando dos Anjos | [GitHub](https://github.com/Luiz290182) | [LinkedIn](https://www.linkedin.com/in/luiz-armando-9692011b7/)

# Faixa Salarial dos Leads e Perfil dos Veículos Visitados (SQL)

Três análises em SQL (PostgreSQL) sobre uma base de leads e visitas de um funil de vendas: a renda dos leads e a classificação e a idade dos veículos visitados.

> **Projeto de estudo**, feito a partir de um curso de SQL. Os dados são de um banco de exercícios de uma concessionária de veículos, e não de uma empresa real. As tabelas do banco não estão incluídas neste repositório.

## Perguntas respondidas

1. Qual a distribuição da renda dos leads por faixa salarial?
2. Os veículos visitados são, em sua maioria, novos ou seminovos?
3. Qual a idade dos veículos mais visitados?

## Análises

### 1. Faixa salarial dos leads

Agrupa os leads em faixas de renda (0-5000, 5000-10000, 10000-15000, 15000-20000 e 20000+) e calcula a participação de cada uma. Usa `CASE` para classificar, uma subconsulta com o total de clientes para calcular a proporção e uma coluna auxiliar (`ordem`) para manter as faixas na sequência certa.

Arquivo: [`sql/faixa_salarial.sql`](sql/faixa_salarial.sql)

![Leads por faixa salarial](docs/grafico_faixa_salarial.png)

### 2. Classificação dos veículos visitados

Classifica cada visita conforme o veículo visitado: **novo**, se tem até 2 anos, ou **seminovo**, se tem mais de 2 anos. A idade é a diferença entre o ano da visita e o ano do modelo. Usa uma CTE para calcular a idade e a classificação antes de contar.

Arquivo: [`sql/classificacao_veiculos.sql`](sql/classificacao_veiculos.sql)

![Veículos visitados: novos e seminovos](docs/grafico_classificacao_veiculos.png)

### 3. Idade dos veículos visitados

Detalha a idade dos veículos visitados em seis faixas (até 2 anos, de 2 a 4, de 4 a 6, de 6 a 8, de 8 a 10 e acima de 10 anos) e calcula a participação de cada uma sobre o total de visitas. Usa uma CTE com duas colunas calculadas: o rótulo da faixa e a ordem de exibição.

Arquivo: [`sql/idade_veiculos_excel.sql`](sql/idade_veiculos_excel.sql)

![Idade dos veículos visitados](docs/grafico_idade_veiculos.png)

## Observações técnicas

- **Idade do veículo:** é calculada em anos de calendário (ano da visita menos ano do modelo), e não pela data exata.
- **Contagem de visitas:** as consultas 2 e 3 contam **visitas**, e não veículos diferentes. Um mesmo veículo visitado várias vezes entra várias vezes na contagem.
- **Valores nulos:** na consulta 1, um lead sem renda cairia na faixa "20000+". Nas consultas 2 e 3, um produto sem ano de modelo cairia em "seminovo" e em "acima de 10 anos". Isso acontece porque o `ELSE` do `CASE` recebe os casos em que nenhuma condição é verdadeira.
- **Limites das faixas:** o valor limite pertence à faixa seguinte (por exemplo, uma renda de exatamente 5000 entra em "5000-10000").
- **Percentuais no Excel:** as colunas de percentual das consultas 1 e 3 são geradas como **texto com vírgula decimal** (por exemplo, `0,412`), para o Excel em português reconhecer o número ao colar o resultado. Sem isso, o Excel lê o ponto como separador de milhar e os gráficos saem zerados ou com valores gigantes. No Excel, basta aplicar o formato Porcentagem.

## O que aprendi

- Classificar dados em faixas com `CASE` e criar uma coluna auxiliar para controlar a ordem de exibição.
- Organizar consultas em etapas com **CTEs**.
- Calcular proporções com subconsultas.
- Extrair partes de uma data com `extract`.
- Preparar o resultado de uma consulta para virar gráfico no Excel.

## Ferramentas

PostgreSQL, pgAdmin e Excel.

## Estrutura do repositório

```
├── README.md
├── sql/
│   ├── faixa_salarial.sql
│   ├── classificacao_veiculos.sql
│   └── idade_veiculos_excel.sql
└── docs/
    ├── grafico_faixa_salarial.png
    ├── grafico_classificacao_veiculos.png
    └── grafico_idade_veiculos.png
```

## Autor

Luiz Armando dos Anjos | [GitHub](https://github.com/Luiz290182) | [LinkedIn](https://www.linkedin.com/in/luiz-armando-9692011b7/)

Luiz Armando dos Anjos | [GitHub](https://github.com/Luiz290182) | [LinkedIn](https://www.linkedin.com/in/luiz-armando-9692011b7/)
