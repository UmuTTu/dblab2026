insert into countries(country_id,country_name)
SELECT producer_country_id cid, producer_country_name
from  denormalized
union 
SELECT star_country_id cid, star_country_name
from denormalized
union
select director_country_id cid, director_country_name
from denormalized
order by cid;

select * from countries;