select
	case
		when dateiff('years', birth_date, current_date) < 20 then '0-20'
		when dateiff('years', birth_date, current_date) < 40 then '20-40'
		when dateiff('years', birth_date, current_date) < 60 then '40-60'
		when dateiff('years', birth_date, current_date) < 80 then '60-80'
		else '80+' end  "faixa etária",
		--count(*)::float/(select count(*) from sales.customers)  as "leads (%)"
		replace(round((count(*)::float/(select count(*) from sales.customers))::numeric, 3)::text, '.', ',') as "leads (%)"
			
from sales.customers
group by "faixa etária"
order by "faixa etária" desc;
