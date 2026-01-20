select * from C264459_kiosk.dagsuppgjor where fk_dagsetning='09.01.2014' 

select * from C264459_kiosk.dagsuppgjor where year(fk_dagsetning)=2014 and fk_greidslumati=6
select * from greidslumatar
select * from banki2 where year(dags)=2014 and abs(upphaed)=2173

update dagsuppgjor
set upphaed = upphaed-2900
where fk_dagsetning='10.29.2014'
and fk_shop=2
and fk_greidslumati=4

select * from dagsuppgjor where fk_dagsetning='04.05.2014'
select * from dagsuppgjor where fk_dagsetning='09.09.2017'
select fk_shop, upphaed as upph, fk_dagsetning as Vegna1
from dagsuppgjor where month(fk_dagsetning) = 7 and fk_greidslumati=9
