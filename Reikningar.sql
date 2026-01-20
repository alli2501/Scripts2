select kennitala, [Name], sum(Amount)
from invoices i, customers c
where i.[Date] >= '11.1.2020'
and c.[No] = i.[CustNo]
group by kennitala, [Name]

select * from featuredproducts where [Category] = 'FURNITURE'
delete from featuredproducts where [Category] = 'FURNITURE'
delete from featuredproducts where [Category] = 'FURNITURE' and ItemNo = 40016355
update featuredProducts set [Category] = 'CANDLES' where [Category] = 'CANDLE'
select * from items where itemno = 40017916
select * 
from invoices i
left outer join customers c
on c.no = i.custno
--where custno = '1000320000034'
where kennitala = '7001693759'
order by [Date] desc

update featuredproducts set [Index] = 9 where itemno=503904

select * from invoices where ReceiptNo = '0000P10011000114750'
update invoices set [status] = 0 where ReceiptNo = '0000P10003000084954'

select * from prices where itemno=500742
WITH cte AS (
  SELECT ReceiptNo, 
     row_number() OVER(PARTITION BY ReceiptNo ORDER BY ReceiptNo) AS [rn]
  FROM invoices
  where [Date] >= '9.1.2020'
  --where ReceiptNo = '0000P10003000179576'
)
DELETE cte WHERE [rn] > 1

select * from pages where handle like 'make-fab%'
update pages set PublishedAt = '01.10.2021' where id = 58710720650

select * from dagsuppgjor where fk_dagsetning = '10.15.2019'

select * from customers where [Name] like 'Menningarh%'
update customers set kennitala = '7001693759' where [Name] like 'Menningarh%'

select * from pages order by publishedat desc
update pages set categoryname = 'SKAPANDI FJÖLSKYLDUVERKEFNI' where id = 59970781322
select * from greidslumatar
select fk_dagsetning, fk_shop
from dagsuppgjor
where year(fk_dagsetning)=2017
and fk_greidslumati=9
except
select fk_dagsetning, fk_shop
from dagsuppgjor
where year(fk_dagsetning)=2017
and fk_greidslumati=1
select * from dagsuppgjor
where fk_dagsetning='07.24.2017'

select max(fk_dagsetning) from dagsuppgjor where fk_shop=1000
select count(*) from dagsuppgjor

select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '11.4.2019'
--and fk_shop=1001
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select * from inv1000 where custno='1000120000046'

select max([Date]) from invoices

select * from dagsuppgjor where fk_dagsetning='08.16.2017'
select fk_dagsetning, sum(upphaed)*-1
from dagsuppgjor
where fk_dagsetning >= '07.22.2017' and fk_dagsetning <= '08.31.2017' and fk_shop=1001 and fk_greidslumati = 7
group by fk_dagsetning

select c.[name], r.InvNo, l.[LineNo], c.kennitala, i.* 
from invoices i, customers c, DKReikningar r, DKLinur l
where c.[No] = i.CustNo
and c.Shop = i.Shop
and r.kennitala = c.kennitala
and l.TotalAmount = i.Amount
and l.InvNo = r.InvNo  
and not c.kennitala is null
and i.[Date] >= '06.06.2018'
and i.CustNo != '900'

select * from events
insert into events (startdate,enddate,fk_eventtype, info, fk_shop)
values ('4.18.2018', null, 3, 'Miğnætursprengja', 1001)


select * from items
select c.[name], c.kennitala, sum(i.amount), round(sum(i.amount)*0.8,0)
from invoices i, customers c
where c.[No] = i.CustNo
and c.Shop = i.Shop
and not c.kennitala is null
and i.[Date] >= '01.01.2020'
and i.CustNo != '900'
group by c.[name], c.kennitala

select * from items where isnumeric(itemno) = 0
delete from purchases where isnumeric(itemno) = 0

update invoices
set [Status] = 1 where 

select c.[name], r.InvNo, l.[LineNo], c.kennitala, i.* 
from invoices i, customers c, DKReikningar r, DKLinur l
where c.[No] = i.CustNo
and c.Shop = i.Shop
and r.kennitala = c.kennitala
and l.TotalAmount = i.Amount
and l.InvNo = r.InvNo  
and not c.kennitala is null
and i.CustNo != '900'

update dkreikningar
set kennitala =	RIGHT('0000000000'+ISNULL(kennitala,''),10)
where len(kennitala)=9	

select * from customers where shop = 1000 order by [No] desc

update customers1001 set kennitala = substring(kennitala,1,6) + substring(kennitala,8,4)
where not kennitala is null

insert into inv1000 (Amount, CustNo, [Date], [Time], StaffID, Shop)
select Amount, CustNo, [Date], [Time], StaffID, Shop from inv1001

insert into Customers1000 (Shop, [No], Name, Kennitala)
select Shop, [No], Name, Kennitala from Customers1001

select * from customers where name like 'Hask%'

insert into customers values(1000, '1000320000037', 'Maria Krajewska', '1804944649')
insert into customers values(1000, '1000320000038', 'Soley mist Hjalmarsdottir', '2911932269')
insert into customers values(1000, '1000120000086', 'haskolinn i reykjavik', '5101054190')
insert into customers values(1000, '1000320000036', 'Gudrun Jona', '1111111111')
insert into customers values(1000, '1000320000035', 'BOKASAFN KOPAVOGS', '4705760579')
insert into customers values(1000, '1000120000083', 'LANGHOLTSSKOLI', '5901823709')
insert into customers values(1000, '1000320000034', 'MENNINGARHUSIN KOPAVOGI', '9999999999')
insert into customers values(1000, '1001220000096', '', '')


select ReceiptNo, count(*) from invoices group by ReceiptNo having count(*) > 1

select * from Invoices where receiptno = '0000P10001000297179'

delete from invoices where [Date] > '9.1.2020'
