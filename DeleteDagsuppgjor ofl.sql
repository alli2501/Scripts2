select max(fk_dagsetning) from dagsuppgjor where fk_shop=1000
exec delete_dagsuppgjor 'KRDU0128',2017

select * from greidslumatar

select * from dagsuppgjor where fk_shop=1001 and year(fk_dagsetning) = 2016

select fk_greidslumati,count(*)
from dagsuppgjor
where fk_shop=1001
and fk_dagsetning >= '10.13.2016'
group by fk_greidslumati

select * from dagsuppgjor where fk_greidslumati = 0

insert into greidslumatar(heiti,lykill) values ('JCB','7820')

update dagsuppgjor set fk_greidslumati=10 where fk_greidslumati=0
