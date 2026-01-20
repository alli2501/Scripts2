select i.[ItemNo], i.[Description], i.[SearchDescription], i.price, i.[Category], i.[Group], dbo.InventoryOfShop(1000, i.itemno) as InvSL, dbo.InventoryOfShop(1001, i.itemno) as InvKR,
(select sum(quantity) from salesdetails where itemno = i.itemno and Shop = 1000 and year([Date]) = 2019) as SalesSL,
(select sum(quantity) from salesdetails where itemno = i.itemno and Shop = 1001 and year([Date]) = 2019) as SalesKR
from items i
where [Category] = 'INTERIOR' and [Group] = 'SEAS INTER' --and [Description] like 'Box%'
and 0 < (select count(*) from purchases where itemno = i.itemno)

and CallOff = 1

exec dbo.toplist '11.5.2019', '11.7.2019', 'INTERIOR', 'SEAS INTER', 1000, 0

select shop, sum(GrossSales)
from items i, salesdetails s
where [Category] = 'INTERIOR' and [Group] = 'WALL DECO' and [Description] like 'Frame%'
and CallOff = 1
and s.itemno = i.itemno
and year(s.[Date]) = 2018 and s.[Date] >= '11.1.2018'
group by shop

insert into [events]
select startdate, enddate, fk_eventtype, info, 1001
from [events]
where startdate > '11.1.2019' and fk_eventtype=4

select * from palletitems where itemno = 40021479

select i.itemno, i.[Description], p.quantity 
from palletitems p, items i
where palletno = 920117395
and i.itemno = p.itemno

select palletno, shop, count(*) from palletitems where [Date] >= '11.15.2019'
group by palletno, shop

select shop, sum(quantity), sum(price * quantity)
from purchases p, items i
where p.[Date] >= '10.1.2019'
and i.itemno = p.itemno
and i.[Category] = 'CANDLE'
and p.itemno = '40019427'
group by shop

