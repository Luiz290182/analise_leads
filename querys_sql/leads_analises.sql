-- Análise de leads
-- Tabelas: sales.customers e temp_tables.ibge_genders


-- (Query 1) Gênero dos leads
-- Colunas: gênero, leads(#)

select
	case
		when ibge.gender = 'male' then 'homens'
		when ibge.gender = 'female' then 'mulheres'
		end as "gênero",
	count(*) as "leads (#)"

from sales.customers as cus
left join temp_tables.ibge_genders as ibge
	on lower(cus.first_name) = lower(ibge.first_name)
group by ibge.gender;


-- (Query 2) Status profissional dos leads
-- Colunas: status profissional, leads (%)
-- Obs.: a coluna "leads (%)" sai como texto com vírgula decimal (ex.: 64,9)
-- para o Excel em português reconhecer o número ao colar o resultado.
-- Por ser texto, a ordenação usa count(*), e não a própria coluna.

select
	case
		when professional_status = 'freelancer' then 'freelancer'
		when professional_status = 'retired' then 'aposentado'
		when professional_status = 'clt' then 'clt'
		when professional_status = 'self_employed' then 'autônomo'
		when professional_status = 'other' then 'outros'
		when professional_status = 'businessman' then 'empresário'
		when professional_status = 'civil_servant' then 'funcionário público'
		when professional_status = 'student' then 'estudante'
		end as "status profissional",
	replace(round(((count(*)::float)/(select count(*) from sales.customers) * 100)::numeric, 1)::text, '.', ',') as "leads (%)"

from sales.customers
group by professional_status
order by count(*);
