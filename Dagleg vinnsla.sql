
update salesdetails
set itemno = replace(itemno, 'IG', '999')
where isnumeric(itemno) <= 0

update Items set [Category] = RTRIM([category])
delete from Purchases where Shop=1001 and [Date] > '10.12.2021'

select * from Variants where SGWebshopId = '461289e0'

delete from sales where [year] >= 2020
select * from prices where itemno=502013

insert into sales (ItemNo, Quantity, GrossSales, [Year], Shop, Deleted)
select ItemNo, sum(Quantity), sum(GrossSales), Year([Date]), rtrim(Shop), 0
from SalesDetails
where year([Date]) >= 2025
and shop = 1005
and ISNUMERIC(itemno) > 0
group by ItemNo, Year([Date]), Shop

select * from sales where year = 2025
select * from sala where [fk_dagsetning] >= '01.01.2025' and fk_shop = 1005

insert into sala (fk_shop, fk_dagsetning, fk_voruflokkur, Sala)
select shop, [Date], sum(GrossSales), Year([Date]), rtrim(Shop), 0
from SalesDetails
--where year([Date]) >= 2025
where [Date] >= '11.01.2025'
and shop = 1005
and ISNUMERIC(itemno) > 0
group by ItemNo, Year([Date]), Shop

select max(fk_dagsetning) from sala where fk_shop = 1005

insert into Purchases ([Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount,Deleted, VariantCode)
select [Date], DocumentNo, ItemNo, 1000, Quantity, RemainingQuantity, CostAmount, Deleted, VariantCode
from purchases
where [Date] > '9.13.2021' and shop = 1001

delete from purchases where [date] > '9.13.2021' and Shop = 1000

update Variants set ShopifyId = 5126303580298 where Code = '502421-001'

select * from items where sgwebshopid = '7bfcba51'
select * from items where itemno=505517
select * from Variants where itemno=506399
select * from Purchases where itemno=505517
select * from prices where itemno=504812

select * from FeaturedProducts where [Category] = 'INTERIOR'

select * from variants where [Description] = 'Multicolor1' and [Description2] like 'Box%'
delete from featuredproducts where [Category] like 'INTERI%'
select * from Purchases where VariantCode = '502857-014'
select * from SalesDetails where VariantCode = '502857-014'
select * from Variants where Code = '502857-014'

select * from items where [Description] like '%glasses%'

select shop, sum(grosssales) from salesdetails
where 
ISNUMERIC(itemno) > 0 and
itemno in (select itemno from items where [Description] like 'Reading glass%')
and year([Date]) = 2020
group by shop

select * from pages where handle like '%loom%'
update pages set PublishedAt = '2.2.2021' where id = 58963034250

select * from stockcounts order by createdat desc
select * from pages order by publishedat desc
delete from pages where id = 81635901578
select * from prices where itemno = '40013917'
select * from customers where [name] like 'New%'

SELECT dbo.InventoryOfShop(1000, 500334)

select * from items i where [Description] like '%canvas%' and exists (select itemno from purchases where itemno = i.itemno)
exec toplist '11.1.2019', '12.24.2019', 'WRAPPING', 'All groups', 'All', 0
select * from items where itemno=40017440

select * from items where [category] = 'HOBBY' and [group] = 'TOOLS'
--Sælgæti
select i.itemno, i.[Description], i.[Group], sum(s.Quantity) as Quantity, sum(s.GrossSales) as GrossSales
from salesdetails s, items i
where s.[Date] >= '10.1.2020' and s.[Date] <= '10.14.2020'
and i.itemno = s.itemno
and ISNUMERIC(s.itemno) > 0
and i.[Category] = 'HOBBY' --and i.[Group] = 'SEWKNITTEX'
--and s.shop in (1000)
group by i.itemno, i.[Description], i.[Group]

select max([Date]) from invoices
select sum(amount) from invoices where [Date] >= '6.1.2020'
select * from invoices where [Date] >= '6.1.2020'
select receiptno, count(*)
from invoices
group by receiptno
having count(*) > 1
select * from invoices where receiptno='0000P10012000292148'
update invoices set receiptno = receiptno + '-2' where receiptno = '0000P10012000292148' and amount = 1429
select max(grosssales) from salesdetails where [Date] = '5.22.2020'

select * from items i where [Description] like 'Advent candle%' and exists (select itemno from purchases where itemno = i.itemno)
select dbo.InventoryOfShop(1000, 40000295, '')
select * from items where barcode = '5711812422731'
select * from salesdetails where shop=1005
SELECT dbo.InventoryOfShop(1000, 40001693)
delete from salesdetails where shop=1005
delete from sales where shop=1005
select count(*) from salesdetails where shop=1005
select * from salesdetails where itemno='500441'
select * from purchases where itemno='500441'
select * from items where itemno = 40025448
select sum(quantity) from salesdetails where itemno='40024250'
select * from items where barcode = '5711812420065'
select * from items where price = 5268
select * from items where [Description] like 'Paper tree deco%' and [Category] = 'KITCHEN'

select * from items where [Description] like 'stretched canvas%' and [Category] = 'PAINTING'

select * from stockcounts where barcode='5711812437223'
select count(*) from stockcounts

update stockcounts set [date] = '1.5.2021' where [date] = '5.1.2021'

select * from salesdetails where shop=1005
select * from 
where [Code] like '502149%'
select * from purchases where itemno=504373 or itemno=40024985 order by [Date] desc

select * from items where barcode like '%e%'

select * from prices where itemno=503205 or itemno=40024749
delete from variants where itemno = 500116 and not code like '%-%'

select * from variants where itemno=500000 or itemno=40024749
select * from items where itemno=500116 or itemno=40024749
select * from barcodes where itemno = 500000
update variants set barcode = '5711812429808' where code = '500000-018'
select * from purchases where VariantCode='500000-001'

delete from purchases where [Date] >= '10.27.2020'
delete from pages where [handle] = 'how-to-make-a-fun-fishing-game-for-children-4'
select max([Date]) from salesdetails where shop=1005
exec toplist '07.05.2020', '07.26.2020', 'All', 'All groups', 'All', 0
exec getDIYPages 1,11,'All'
delete from salesdetails where isnumeric(itemno) = 0

select * from items where [Description] like 'Acrylic%'
5711812449806                                     
select * from stockcounts where barcode like '5711812449806%'

select * from items where barcode = '5711812429846'

select * from salesdetails where VariantCode = '500000-001' order by [date] desc

select v.code, v.barcode, v.[description], v.description2, sum(quantity)  
from variants v, stockcounts s 
where s.itemno = 500000
and v.barcode = s.barcode
group by v.code, v.barcode, v.[description], v.description2

update pages set publishedat = '1.17.2021' where handle like 'Add-person%'

select * from stockcounts where barcode = '5711812428412'

delete from stockcounts where [location] like '1%' and [Date] >= '1.4.2021'
select * from StockItem where itemno like '500000%' order by itemno
drop table stockitemoverview

select * from sala where fk_shop = 
select count(*) from salesdetails where shop = 1005
select count(*) from salesdetails where shop = 1005
delete from salesdetails where shop=1005
delete from sales where shop=1005

select itemno, [description], SGWebshopId, price from items
where not SGWebshopId is null and not price is null

select itemno, sum(quantity) from salesdetails where [Date] >= '5.30.2020' group by itemno

select * from palletitems where itemno = 40023003
select * from palletitems where [date] < '6.9.2020'

select i.[description], p.* from 
palletitems p, items i
where palletno = 920207690
and i.itemno = p.itemno

select [Date], sum(quantity)
from salesdetails
where itemno = 40023872
and shop = 1001
group by [Date]

select [Date], count(*) from palletitems where shop = 1000 group by [Date] order by [Date] desc
delete from purchases where [date] = '8.11.2020'
select * from purchases where itemno = 501761

select itemno from items
not exists

select * from pages order by publishedat desc
delete from pages where id = 59576385674
select itemno, variantcode, shop, sum(quantity) as quantity
from salesdetails where [Date] >= '9.14.2020' group by itemno, variantcode, shop
alter table barcodes add SGWebshopId nvarchar(50)
update barcodes set barcode = trim(barcode) where itemno >= 500000 and itemno <= 599999
select * from barcodes where itemno=40024748
select * from barcodes where sgwebshopid = 'ef797f7a'
select * from items where sgwebshopid = 'ef797f7a'
40024258
select * from items where itemno = 501336
update items set SGWebshopId = null where itemno = 501336 
update barcodes set SGWebshopId = null where itemno = 501336 
select * from items where SGWebshopId = '2e70b512'
select * from salesdetails where shop=1005 and [Date] = '10.24.2020'itemno='40024252' order by [Date] desc
select * from items where [description] like '%baking%'
select * from prices where itemno = 502809
select * from purchases where itemno=40024748 order by [Date] desc
select * from salesdetails where itemno='40024748'
select * from items where [Description] like 'Crocket%'
A&C Pløk, Summer w. fruit flav
select  * from prices where itemno=40016921
and salescode='ISLAND'

select * from barcodes where not variant is null

select * from items where SGWebshopId = '71ba17d4'
select * from items where SGWebshopId = 'a174f99a'
select * from items where SGWebshopId = '841d34d4'
select * from items where SGWebshopId = 'd86ee80f'

select * from salesdetails where itemno=40023003

select * from items where SHOPIFYid='9fcc534e'
select * from items where [Group] like 'SEWKNIT%'

select * from items where itemno=502526

select * from items where SearchDescription = 'OEKO-TEX(R) COTTON YARN, 50 G,'
select sum(price * quantity) from count2017

select * from prices where itemno=40017966


select i.itemno, i.price, max(unitprice)
from prices p, items i
where salescode='ISLAND' and startdate <= getdate() and enddate is null
and i.itemno = p.itemno
and not i.ShopifyId is null
group by i.itemno, i.price

select * from Items where ItemNo= 505614

delete from SalesDetails where [Date] = '11.19.2021'

select * from pages where handle like 'embossed-napkin%'
exec turnover 1,'','11.01.2021','11.21.2021'
select * from SalesDetails where ItemNo like 'bordfaetur%'

update SalesDetails set ItemNo = '49999998' where ItemNo like 'grofofinn%' and (GrossSales / Quantity) = 6640

select * from Barcodes where Barcode = '5711812354346'

select max([Date]) from salesdetails where shop = 1005

exec Item_Inventory '500438'
select Shop, SUM(quantity) from SalesDetails where [Date] = '11.21.2021' and ItemNo='500438' group by shop

select * from items where not subgroup is null
select * from items where subgroup = 'ORNAMENTS'

insert into Purchases ([Date], DocumentNo, ItemNo, Shop, 
update Variants set ShopifyId = (select ShopifyId from Variants where Code = '501223-002') where Code = '501223-001'
select * from SalesDetails where ItemNo='501223' and [Date] = '11.19.2021' and Shop = 1000
select * from Purchases where VariantCode='500438-049'
select * from SalesDetails where VariantCode='501374-001'
select * from SalesDetails where variantcode like '50013918%'

select * from Variants where Code like '507915-001%'

select * from prices where itemno=503854

select * from Variants where SGWebshopId = '3ca17639'

select * from items where price >2800 and price < 3000
select dagsetning, viðskiptavinir from vidskiptadagar where dagsetning >= '3.1.2020' and fk_shop = 1000

select sum(quantity*price) as salesprace
from purchases p, items i
where p.[Date] = '3.3.2020' and i.itemno = p.itemno
and i.[Category] = 'PAINTING'

select sum(quantity * unitprice) as costprice
from purchases p, prices i
where p.[Date] = '3.3.2020' and i.itemno = p.itemno and i.enddate is null and i.salescode='SGI-EX'

select *
from purchases p, prices i
where p.[Date] = '3.3.2020' and i.itemno = p.itemno and i.enddate is null and i.salescode='SGI-EX'

and i.[Category] = 'PAINTING'

select * 
from Items
where Price != (select top 1 unitprice from prices where itemno = items.itemno and StartDate <= GETDATE() and (enddate is null or EndDate > GETDATE()) and salescode like 'ISLAND%' order by StartDate desc)

update items
set price = (select top 1 unitprice from prices where itemno = items.itemno and StartDate <= GETDATE() and (enddate is null or EndDate > GETDATE()) and salescode like 'ISLAND%' order by StartDate desc)
where Price != (select top 1 unitprice from prices where itemno = items.itemno and StartDate <= GETDATE() and (enddate is null or EndDate > GETDATE()) and salescode like 'ISLAND%' order by StartDate desc)
where price = 0 or price is null

select top 1 unitprice from prices where itemno = 506496 and enddate is null and salescode like 'ISLAND%'

select * from items where itemno=40023649

select * from Prices where SalesCode like 'DISCOU%'

select * from prices where itemno = 506496 and SalesCode = 'ISLAND'

select * from items where barcode = '5711812383537'
select * from items where itemno = 500000
select count(*) from prices
--select * from prices
select * from salesdetails where itemno = '503588'
select * from prices where itemno = 40005096 and enddate is null

select itemno, [Description], convert(decimal(10,2), ratio) as ratio from (
select i.itemno, i.[Description],
(select top 1 unitprice / 1.24 from prices p1 where p1.itemno=i.itemno and SalesCode = 'ISLAND' and enddate is null) /
(select top 1 unitprice * 19.7 from prices p2 where p2.itemno=i.itemno and SalesCode = 'SGI-EX' and enddate is null) as ratio
from items i
where [Category] = 'PAINTING') t
where not ratio is null

select * from items where itemno =40012218 
where [Category] = 'PAINTING'

select count(*) from prices
update items set [Category] = RTRIM([Category]), [Group] = RTRIM([Group])
insert into lyklar values ('7104', 'Endurbætur og stækkun í Smáralind', '', '', '', '', '', '')
insert into lyklar values ('7102', 'Endurbætur og stækkun í Smáralind án VSK', '', '', '', '', '', '')
insert into lyklar values ('8760', 'ISB 983387', '', '', '', '', '', '')

select * from banki where textalykill = '03' and year(dags)=2019 and lykill='9322'
update banki set lykill = '8760' where textalykill = '03' and year(dags)=2019 and lykill='9322'
update banki set fylgiskjal = id where year(dags)=2019

update banki set lykill = rtrim(lykill) where year(dags) = 2019
select sum(upphaed) from banki where year(dags) = 2019
select * from banki where lykill = '9419'
update banki set lykill = '9412' where lykill = '9419'
select * from vidskiptadagar where year(dagsetning) = 2020 and fk_shop=1000

delete from banki where id in ('237','238')
select * from banki where dags='12.10.2019'
select * from banki where kennitala = '1901586169'
select * from banki where skyring = 'Skuldabréf' and year(dags) = 2019
update banki set skyring = 'Te og kaffi hf.' where kennitala = '5304840179' and year(dags) = 2019 and lykill = '7815'
select fk_dagsetning, sum(sala) 
from sala 
where fk_shop=1001 and 
fk_dagsetning >= '1.1.2019' and fk_dagsetning <= '12.31.2019'
group by fk_dagsetning
order by fk_dagsetning
select * from banki where lykill = '9322' and year(dags)=2019 and textalykill != '51'
select fk_dagsetning, sum(upphaed) 
from dagsuppgjor 
where fk_shop=1001 and 
fk_dagsetning >= '1.1.2019' and fk_dagsetning <= '12.31.2019'
group by fk_dagsetning
order by fk_dagsetning

select * from sala where fk_dagsetning = '12.2.2019' and fk_shop=1000
select * from dagsuppgjor where fk_dagsetning = '12.2.2019' and fk_shop=1000
delete from dagsuppgjor where fk_dagsetning='12.22.2019' and fk_shop=1000
delete from salesdetails where [Date] = '12.18.2019' and shop=1001

select i.itemno, s.*
from salesdetails s 
left join items i on s.itemno = i.itemno
where [Date] = '12.2.2019' and shop=1000
order by i.itemno
select * from items where itemno=40022549

update dagsuppgjor set upphaed=-7505 where fk_dagsetning='4.28.2019' and fk_shop=1000 and fk_greidslumati=11
select sum(sala) from sala where fk_dagsetning = '12.18.2019' and fk_shop=1001
select sum(upphaed) from dagsuppgjor where fk_dagsetning = '12.18.2019' and fk_shop=1001

select * from greidslumatar
update greidslumatar set lykill = '7860' where id = 11
select * from where [Date] >= '1.19.2020'

update stockcounts set [Date] = '1.6.2020' where [Date] = '1.1.2020'

select i.itemno, [Description], sum(s.Quantity),
(select sum(quantity) from salesdetails where itemno = i.itemno and year([Date]) >= 2019 ) as sales,
(select sum(quantity) from purchases where itemno = i.itemno and year([Date]) >= 2019) as purchases
from items i, stockcounts s
where [Description] like '%foam pad%' --and [Category] = 'TOYS'
and s.itemno = i.itemno and s.[Date] >= '1.1.2020'
group by i.itemno, [Description]--, s.[Location]
order by s.[Location]

select i.itemno, i.[Description], i.[Category], i.[Group], 
(select convert(varchar(20), max([Date]), 104) from purchases where itemno = i.itemno) as MaxDate, 
sum(s.[Value]) as [Value]
from stockcounts s, items i
where s.[Date] >= '1.6.2020'
and i.itemno = s.itemno
group by i.itemno, i.[Description], i.[Category], i.[Group]

select i.itemno, [Description], sum(s.Quantity) as Quantity,
(select sum(quantity) from salesdetails where itemno = i.itemno and year([Date]) >= 2019 and shop = 1000) as salesSL,
(select sum(quantity) from salesdetails where itemno = i.itemno and year([Date]) >= 2019 and shop = 1001) as salesKR,
(select sum(quantity) from purchases where itemno = i.itemno and year([Date]) >= 2019) as purchases
from items i, stockcounts s
where [Description] like '%Cake%' and [Category] = 'PARTY'
and s.itemno = i.itemno and s.[Date] >= '1.1.2020'
group by i.itemno, [Description]--, s.[Location]

select i.itemno, [Description], sum(s.[Value]) as [Value],
(select sum(grosssales) from salesdetails where itemno = i.itemno and year([Date]) >= 2019 and shop = 1000) as salesSL,
(select sum(grosssales) from salesdetails where itemno = i.itemno and year([Date]) >= 2019 and shop = 1001) as salesKR,
(select sum(quantity) from purchases where itemno = i.itemno and year([Date]) >= 2019) as purchases
from items i, stockcounts s
where [Description] like '%Cake%' and [Category] = 'PARTY'
and [location] like '1%'
and s.itemno = i.itemno and s.[Date] >= '1.1.2020'
group by i.itemno, [Description]--, s.[Location]

select p.itemno, i.[Description], sum(quantity)
from purchases p, items i
where p.[Date] = '3.3.2020' and i.itemno = p.itemno and i.[Description] like 'Cake deco%'
group by p.itemno, i.[Description]

select min([Date]) from salesdetails

select * from stockcounts where [Location] = 2000 and [Date] = '1.1.2020'

select sum(sala) from sala
where fk_dagsetning = '1.19.2020' and fk_shop=1000

update sala
set sala = (
select sum(grosssales) 
from salesdetails s, items i
where [Date] = '12.18.2019' and shop=1001 and i.itemno = s.itemno and i.[Category] = 'FOOD')
where fk_dagsetning = '12.18.2019' and fk_shop=1001 and fk_voruflokkur = 3

select * from voruflokkar

delete from salesdetails where id = 'A3295B6A-6CD5-44D6-AB7C-2815AF521807'

update salesdetails
set quantity = 4, grosssales = grosssales - 21960 where id = 'AF3E9C4A-F8A4-4496-9B09-1D6384840374'

alter table heatmap alter column itemno varchar(50) not null
select * from heatmap where itemno='40005093'
delete from heatmap where  itemno='40005093'

select [Date], shop, sum(grosssales)
from salesdetails
where itemno=40017440
and [Date] >= '11.1.2019'
group by [Date], shop
order by [Date] desc, shop

select count(*) from heatmap

select p.itemno, i.[Description], shop, quantity, (select quantity from purchases p2 where p2.itemno = p.itemno and p2.shop = p.shop and p2.[Date]='11.21.2019') as p2
from purchases p, items i
where p.[Date] = '11.19.2019'
and i.itemno = p.itemno

select * from items where [Description] like '%ball%' and price = 454
select * from barcodes where barcode = '5711812311219'
select * from barcodes where barcode = '5711812344613'
select * from barcodes where barcode = '5711812344637'
select * from barcodes where barcode = '5711812344590'
select * from barcodes where barcode = '5711812174715'
select * from barcodes where barcode = '5711812260722'
select * from barcodes where barcode = '5711812311028'
select * from barcodes where barcode = '5711812311035'
select * from barcodes where barcode = '5711812311011'
select * from barcodes where barcode = '5711812311356'
select * from barcodes where barcode = '5711812347454'
select * from barcodes where barcode = '5711812313169'
select * from barcodes where barcode = '5711812344705'
select * from barcodes where barcode = '5711812260692'
select * from barcodes where barcode = '5711812344842'

select * from barcodes where barcode = '5711812343616'
select * from barcodes where barcode = '5711812346310'
select * from barcodes where barcode = '5711812354551'
select * from barcodes where barcode = '5711812328477'
select * from barcodes where barcode = '5711812328460'

select p.shop, pl.no, p.itemno, i.[Description], i.[Category], i.[Group], sum(p.CostAmount), i.Price * pl.Quantity as SalesAmount
from purchases p, items i, palletitems pl
where p.[Date] = '2.11.2020' and i.itemno = p.itemno and pl.itemno = p.itemno and pl.shop = p.shop
group by p.shop, pl.palletno, p.itemno, i.[Description], i.[Category], i.[Group], i.price, pl.quantity

delete from vidskiptadagar where dagsetning >= '2.15.2020'
delete from dagsuppgjor where fk_dagsetning >= '2.15.2020'

delete from salesdetails where [Date] >= '12.13.2019' and itemno = 99900004
select count(*) from salesdetails where [Date] >= '12.13.2019'
delete from purchases where [Date] >= '5.19.2020'
update purchases set [Date] = '1.7.2020' where [Date] = '1.14.2020'
select * from palletitems where itemno = 40005090
delete from purchases where [Date] = '12.18.2019'

update purchases set [Date] = '12.18.2019' where [Date] = '12.20.2019'
update purchases set [Date] = '11.05.2019' where [Date] = '11.08.2019'
update purchases set [Date] = '10.29.2019' where [Date] = '11.02.2019'
update purchases set [Date] = '10.22.2019' where [Date] = '10.24.2019'
update purchases set [Date] = '10.15.2019' where [Date] = '10.18.2019'
update purchases set [Date] = '10.08.2019' where [Date] = '10.12.2019'


select dagsetning, [Viðskiptavinir] from vidskiptadagar where dagsetning >= '12.1.2019' and fk_shop = 1000

select * from customers where name like 'Rak%'
-- Úttekt á vörukaupum
select ino, [Description], calloff, price, quantity,
(select ISNULL(sum(quantity),0) from purchases where itemno = ino and [Date] >= '5.1.2019' and shop=1000) as SL,
(select ISNULL(sum(quantity),0) from purchases where itemno = ino and [Date] >= '5.1.2019' and shop=1001) as KR
from (
select i.[ItemNo] as ino, i.[Description], i.calloff, i.price, sum(Quantity) as quantity
from purchases p, items i
where p.[Date] >= '5.1.2019'
and i.itemno = p.itemno
group by i.[ItemNo], i.[Description], i.calloff, i.price) as t

select shop, sum(grosssales) as sales
from salesdetails
where [Date] >= '5.1.2019'
group by shop

select * from customers where name like 'Hafnarf%'
7001962169
6403944479
select * from snidmat where tilvisun = 7001962169

DECLARE @Result datetime
SELECT @Result = @date

select * from items where [Description] like 'Acrylic col%' order by itemno
update items
set inventorysl = select 

update items set inventorykr = 0 where inventorykr is null

update items
set inventorykr = dbo.InventoryOfShop(1001, items.itemno)
where calloff = 1
and [Category] = 'PAINTING'

select itemno, [Description], [Category], [Group], inventorysl, inventorykr, inventorysl+inventorykr as inventory,
(select sum(quantity) from salesdetails where itemno = i.itemno and year([Date]) = 2020 and shop = 1000) as SalesSL,
(select sum(quantity) from salesdetails where itemno = i.itemno and year([Date]) = 2020 and shop = 1001) as SalesKR
from items i
where calloff = 1
and [Category] = 'PAINTING'
 
where itemno = 40012447

(select isnull(quantity, 0) from (
    select
        quantity,
        row_number() over(partition by itemno order by [Date] desc) as rn
    from
        stockcounts
	where
		itemno = items.itemno
		and [location] >= 1000 and [location] < 2000
) as t
where t.rn = 1)
--select isnull(sum(quantity),0) from stockcounts
--where itemno = items.itemno
--and [location] >= 1000 and [location] < 2000)
+
(select isnull(sum(quantity),0) from purchases
where itemno = items.itemno
and shop = 1000
and [Date] > '1.1.2019')
-
(select isnull(sum(quantity),0) from sales
where itemno = items.itemno
and shop = 1000
and [Year] = '2019')

update items
set inventorykr = 
(select isnull(sum(quantity),0) from stockcounts
where itemno = items.itemno
and [location] >= 2000)
+
(select isnull(sum(quantity),0) from purchases
where itemno = items.itemno
and shop = 1001
and [Date] > '1.1.2019')
-
(select isnull(sum(quantity),0) from sales
where itemno = items.itemno
and shop = 1001
and [Year] = '2019')

select * from items where itemno=40012435

select i.itemno, i.[Description], sum(grosssales), sum(quantity)
from items i, salesdetails s
where s.[Date] = '9.6.2018'
and i.itemno = s.itemno
and s.shop = '1000'
group by i.itemno, i.[Description]

SELECT        SUM(Quantity) AS Expr1
FROM            Salesdetails
WHERE        (ItemNo = 40017217) and year([Date]) >= 2018

where not inventorysl is null

select * from items where not inventorysl is null

select sum(grosssales), sum(quantity) from salesdetails where itemno=40018367 and datepart(wk,[Date]) = 30 and shop=1000
and year([Date]) = 2019
select * from customers where [No] = '1000320000001'

select * from dagsuppgjor where fk_dagsetning = '1.8.2018' and fk_shop = 1001
delete from purchases where [Date] >= '1.1.2019' and shop=1001 and quantity > 0

select * from items where itemno=40017217

update purchases
set costamount = costamount / quantity
where [Date] > '1.1.2019'

select * from items where price = 690 and [Category] = 'FOOD'

select [Location], sum(quantity)
from stockcounts
group by [Location]

select sum(grosssales)
from salesdetails
where [Date] > dateadd(day, -21, getdate())
and shop = 1000
and itemno in
(select itemno from stockcounts
where [Location] = 1260)

select sum(grosssales)
from stockcounts c, salesdetails s
where [Location] = 1234
and s.itemno = c.itemno
and s.[Date] > dateadd(day, -21, getdate())
and s.shop = 1000

select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '3.19.2020'
and fk_shop=1000
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

delete from dagsuppgjor where fk_shop = 1000 and fk_dagsetning >= '3.19.2020'
