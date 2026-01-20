select * from [items] where [description] like '%it %'
select 

exec Item_Inventory 507968

select shop, SUM(grosssales) from SalesDetails where [Date] >= '1.1.2020' and [Date] <= '12.31.2020' group by Shop

select i.ItemNo, i.[Description], i.[Barcode], p.* 
from [items] i, purchases p
where i.vendor = '50100' and i.price <= 10
and p.itemno = i.itemno

select Vendor from items where itemno = 506476
Vendor: 11985
select UnitPrice from prices where itemno = 506476 and SalesCode = 'ISLAND'
Price: 722


select code, SUM(quantity)
from Variants v, SalesDetails s
where v.itemno=502254
and s.variantcode = v.code
and YEAR(s.[Date]) = 2021
group by code

select code, SUM(quantity)
from Variants v, Purchases s
where v.itemno=502254
and s.variantcode = v.code
and YEAR(s.[Date]) = 2021
group by code

select SUM(grosssales) from SalesDetails  where ItemNo = '502200' and YEAR([Date]) = 2020
select SUM(costamount), SUM(quantity) from Purchases where ItemNo = 502200 and YEAR([Date]) = 2020

select * from Purchases where ItemNo = 40017134
select SUM(grosssales) from SalesDetails where itemno = '40017134'

select * from SalesDetails where ItemNo = '502979' and Shop=1005 

select MONTH([Date]), SUM(Quantity)
from Items i, SalesDetails s
where 
i.[Category] = 'FURNITURE'
and i.[Group] = 'SEATING'
and s.ItemNo = i.ItemNo
and ISNUMERIC(s.ItemNo) > 0
and s.[Date] >= '1.1.2017' and s.[Date] <= '12.31.2017'
group by MONTH([Date])

select * from FeaturedProducts

select * from StockCounts where ItemNo=502221

select SUM(grosssales) from SalesDetails where Shop=1005 and [Date] >= '11.13.2021'

select * from Purchases where ItemNo=503041 and shop = 1005
select * from Variants where SGWebshopId = 'x0d50a98'

select sum(quantity) from salesdetails where VariantCode = '502858-005' and shop = 1000
select * from purchases where VariantCode = '502858-005' and shop = 1000

select * from variants where SGWebshopId = '521c5c0'
select * from variants where itemno=501310
update variants set ShopifyId = 6696693137546, SGWebshopId = '521c5c0' where code = '501310-002'

exec itemdetails '501135', '01.01.2021'
select * from var
exec Item_Inventory '501135'
exec ItemVariants '501135'
select SUM(quantity) from StockCounts where Barcode like '5701141009321%' and [Date] >= '1.1.2021'
select shop,SUM(quantity) from Purchases where VariantCode = '501135-015' and [Date] >= '1.1.2020' and [Date] <= '12.31.2020' group by shop

select shop,SUM(quantity) from SalesDetails where VariantCode = '501135-015' and [Date] >= '1.1.2020' and [Date] <= '12.31.2020' group by shop

select i.itemno, i.[description], i.Vendor, count(*) as quantity 
from salesdetails s, items i
where year([Date]) = 2016
and i.itemno = s.itemno
and i.[Description] like '%jar%'
group by i.itemno, i.[description], i.Vendor


select * from heatmap where itemno = '40001742'

select h.itemno, i.[description], h.[Date], count(*) 
from heatmap h, items i
where ISNUMERIC(h.itemno) > 0
and i.itemno = h.itemno
group by h.itemno, i.[Description], h.[Date]

select sum(quantity) from salesdetails
where itemno='40001742' and [Date] >= '1.1.2020' and [Date] <= '12.31.2020'

select sum(quantity) from salesdetails
where variantcode='501135-012' and [Date] >= '1.1.2021' and [Date] <= '12.31.2021'
select * from Vidskiptadagar where Dagsetning = '12.19.2021'

select sum(quantity) from purchases
where variantcode='501135-012' and [Date] >= '1.1.2020' and [Date] <= '12.31.2020'

select * from stockcounts where Barcode like '5701141005040%'

select i.itemno, i.[Description], i.SubGroup, s.shop, sum(quantity) as quantity, sum(grosssales) as sales, (select sum(quantity) from purchases where itemno = i.itemno and shop = s.shop and [Date] > '1.1.2021') as purchases
from items i, salesdetails s
where [Description] like 'Manil%'
and s.itemno = i.itemno
and ISNUMERIC(s.itemno) > 0
and s.[Date] >= '1.1.2021'
group by i.itemno, i.[Description], i.SubGroup, s.shop

select * from Variants where ItemNo = 502764
502941-002
update Variants set ShopifyId = '5347236937866', SGWebshopId = '48b26f80' where ItemNo=500465 and SGWebshopId = ''
5366608691338
exec item_inventory 505130

delete from featuredproducts where [Category] = 'HOBBY'
select * from featuredproducts where [Category] = 'HOBBY'

select * from featuredproducts where [Category] like 'STAT%'

select * from salesdetails where VariantCode='500438-050' order by [Date]

select * from items where itemno = 40001717
update Variants set ShopifyId = '6599034601610' where Code = '502343-001'

select * from variants where ShopifyId = 5366607249546

delete from purchases where [Date] > '05.17.2022'

update items set subgroup = trim(subgroup)

select * from items where itemno=502631

select v.costprice, v.[description], i.*
from items i, variants v
where i.[Description] like 'Beach mat%'
and v.itemno = i.itemno

select sum(v.costprice * p.quantity), sum(quantity)
from items i, purchases p, variants v 
where i.[Description] like 'kids pop%'
and p.itemno = i.itemno
and v.code = p.variantcode

select i.itemno, sum(p.grosssales), sum(p.quantity)
from items i, salesdetails p 
where i.[Description] like 'kids pop%'
and p.itemno = convert(varchar(100), i.itemno)
and isnumeric(p.itemno) > 0
group by i.itemno

select max([Date]) from salesdetails

select * from salesdetails where [Date]  = '6.1.2022'
select * from vidskiptadagar order by dagsetning desc
delete from salesdetails where [Date] = '6.1.2022'


exec toplist '7.20.2020', '8.2.2020', 'All', 'All groups', '1000', 0

select i.SubGroup, sum(quantity), sum(grosssales)
from SalesDetails s, items i
where s.[Date] > '11.1.2021' and s.[Date] <= '12.18.2021'
and ISNUMERIC(s.itemno) > 0
and i.itemno = s.itemno
and i.SubGroup like 'GIFT TAGS%'
group by i.SubGroup

select shop, i.SubGroup, sum(quantity), sum(grosssales)
from SalesDetails s, items i
where s.[Date] > '10.1.2021' and s.[Date] <= '12.18.2021'
and ISNUMERIC(s.itemno) > 0
and i.itemno = s.itemno
and i.SubGroup like 'GIFT TAGS%'
group by shop, i.SubGroup

select shop, sum(quantity), sum(grosssales)
from SalesDetails s, items i
where s.[Date] > '10.1.2020' and s.[Date] <= '12.18.2020'
and ISNUMERIC(s.itemno) > 0
and i.itemno = s.itemno
and (i.SubGroup like 'ORNAMENTS%' or i.SubGroup like 'GLASSBALLS%' or i.SubGroup like 'BALL GLASS%')
group by shop

select subgroup, count(*) from items where [Description] like '%ball%' group by SubGroup

select * from items where SubGroup like 'ORNAMENT%'

select sum(grosssales) from salesdetails where [Date] >= '1.1.2021' and [Date] <= '12.31.2021'

select i.itemno, i.[description], p.shop, sum(quantity), max(p.[Date]), (select max([Date]) from salesdetails where itemno = i.itemno and shop = p.shop)
from items i, purchases p
where i.SubGroup like 'GIFT TAGS%'
and p.itemno = i.itemno
and p.[Date] >= '10.1.2021'
group by i.itemno, i.[description], p.shop
order by i.itemno, p.shop

select sum(grosssales) from salesdetails where [Date] > '11.1.2021' and [Date] <= '12.31.2021' and shop = 1005
select * from salesdetails where [Date] > '10.1.2020' and [Date] <= '12.31.2020' and shop = 1005 and itemno like '502633'

select i.SubGroup, sum(quantity), sum(grosssales)
from SalesDetails s, items i
where s.[Date] > '11.1.2019' and s.[Date] <= '12.18.2019'
and ISNUMERIC(s.itemno) > 0
and i.itemno = s.itemno
and i.SubGroup like 'GIFT TAGS%'
group by i.SubGroup

select * from Purchases where ItemNo = 502941
select variantcode, SUM(quantity)
from SalesDetails
where ItemNo='501986'
and Shop = 1001
and year([Date]) = 2020
group by VariantCode

select * from Purchases where ItemNo=501135 and [Date] = '10.25.2021' and Shop=1005
select * from StockCounts where ItemNo = 500042

select * from pickinglists
select * from PickingListItems where pickinglist_id = '8A09BF3C-004D-44DE-8AD2-EB1E0D57F5B2' order by Quantity desc
update PickingListItems set Created = GETDATE() where pickinglist_id= 'DDBA7991-94CC-4C75-BBD8-09D84B1E4BE9' 
update PickingListItems set ItemNo = RTRIM(Itemno) where pickinglist_id= 'DDBA7991-94CC-4C75-BBD8-09D84B1E4BE9' 

select * from pages where handle like 'gift-wrapping%'
select * from Pages where PublishedAt = '09.25.2018'
delete from Pages where Id = 80833609866

delete from SalesDetails where [Date] = '11.10.2021'
select * from Variants where sgwebshopid = '90a97d1f'
select * from Variants where Code = '501501-018'
select * from Purchases where VariantCode = '500116-001'
select * from SalesDetails where VariantCode = '500116-001'

select * from pages where handle like '%tinkerbell%'

update items set [Category] = trim([Category]) where [Category] != trim([Category])

select * from variants where SGWebshopId = '5f8824fa'
select * from items where SGWebshopId = '5f8824fa'
select * from variants where code like '500263%'

select i.custno, convert(varchar(20), [Date], 104), Amount, i.Shop, ReceiptNo, [Name], Kennitala
from invoices i, customers c
where year([Date]) = 2021 
and c.no = i.CustNo
and c.shop = i.Shop
order by [Date]

select * from purchases where itemno = '505871'

exec itemdetails '504589', '01.01.2017'

exec item_inventory 508645

select * from variants where itemno=508645

select * from prices where itemno = 508645

exec stockvalue 'NAPKINS', 1

select count(*) from stockvalues

select * from variants where itemno > 508000


select * from stockitem

select sum(grosssales)
from salesdetails s
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'
and 0 < (select count(*) from stockitem i where substring(i.itemno, 1, 6) = trim(s.itemno))

alter table StockItem add VariantCode varchar(255)

select sum(grosssales)
from salesdetails s, items i
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'
and i.itemno = s.itemno
and i.CallOff > 0

select * from prices where itemno = 508256

select sum(grosssales)
from salesdetails s
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'

update customers set [Name] = 'Reykjavíkurborg' where [Name] like 'Reykjav%'

select * from customers
update customers set [Name] = trim([Name])
select * from customers where kennitala = '6505982029'

update customers
set [Name] = 'Suðurnesjabær', kennitala = '5505181200'
where [No] = '1000320000044' and shop = 1000

SELECT DISTINCT [Date], '' AS Expr1, ItemNo, VariantCode, Shop, Quantity, RemainingQuantity, CostAmount, Deleted
FROM            Purchases
WHERE        (ItemNo = 505257) AND (Quantity > 0)

delete from purchases where [Date] >= '04.7.2022'

select * from purchases where itemno = 505257
update purchases set shop = 1000 where id = '6F65B9C3-CEA9-4965-AD2D-26DEBB3D0C04'
update purchases set shop = 1000 where id = '6813EFD4-9515-4208-9D81-2F3276134FAC'
update purchases set shop = 1001 where id = '6748B931-489D-41DE-903F-65A5F8902C46'
update purchases set shop = 1001 where id = 'E8CAED9B-F83F-4D89-9DE2-ADDE283D013E'
update purchases set VariantCode = trim(variantcode) where itemno = 505257



select * from pages where handle like 'CREATE-WONDERFUL-BLOB%'
update pages set PublishedAt = '10.13.2021' where id = 60008235146
select * from variants where itemno = 500000
select * from purchases where VariantCode = '500000-001' order by [Date]
select * from purchases where VariantCode = '500000-017' order by [Date]

select month([Date]) as mon, shop, sum(quantity)
from salesdetails
where (VariantCode = '500000-001' or ItemNo = '40012447')
and [Date] >= '01.01.2017' and [Date] <= '12.31.2017'
and shop = 1001
group by month([Date]), shop
order by month([Date]), shop

select * from stockitem where [Description] like 'Pin%'
select variantcode, sum(quantity)
from salesdetails
where itemno='503303'
group by variantcode

select * from items where Vendor = '11858'

select month([Date]) as mon, shop, sum(quantity)
from purchases
where (VariantCode = '500000-001' or ItemNo = '40012447')
and [Date] >= '01.01.2017' and [Date] <= '12.31.2017'
and shop = 1000
group by month([Date]), shop
order by month([Date]), shop


select i.ItemNo 
from items i, prices p
where vendor = (select Vendor from items where itemno = 506479)
and p.itemno = i.itemno
and p.SalesCode = 'ISLAND'
and p.UnitPrice = (select UnitPrice from prices where itemno = 506479 and SalesCode = 'ISLAND')
and i.itemno > 600000

select * from stockitem
select * from Variants where ItemNo = 504501

select * from featuredproducts
delete from FeaturedProducts where [Category] = 'TOYS'
select * from FeaturedProducts where [Category] = 'TOYS'

select * from greidslumatar
select count(*) from dagsuppgjor where year(fk_dagsetning) = 2020 and fk_shop=1001

select * from Purchases where ItemNo=501339
select * from Items where [Description] like '%easter%'

select * from invoices where [Date] = '7.1.2020'
select * from sala where fk_shop=1000
select [Date], ItemNo, Shop, VariantCode, COUNT(*)
from Purchases where ItemNo=501141
group by [Date], ItemNo, Shop, VariantCode
having COUNT(*) > 1
update Purchases
set VariantCode = '' where ItemNo = 501141 and VariantCode is null

select * from Banki where YEAR(Dags) = 2020 and Tilvisun = '5108161530'

update Banki set Lykill = '9410' where Sedilnumer like 'laun%' or Sedilnumer like 'leiðr.l%' and YEAR(Dags) = 2021 and Lykill = 'XXXX'
update Banki set Lykill = '4410' where Tilvisun = '4709051740' and YEAR(Dags) = 2021 and Lykill = 'XXXX'
update Banki set Lykill = '9412' where Tilvisun = '4710080280' and YEAR(Dags) = 2021 and Texti != 'Kostnaðr'
update Banki set Lykill = '7658' where YEAR(Dags) = 2021 and Texti = 'Fjármagnstekjuskattur'
update Banki set Lykill = '4261' where YEAR(Dags) = 2021 and Tilvisun = '5809952099'

update Banki set lykill = '9410' where Texti = 'Millifært' and Tilvisun = '5810051050' and YEAR(Dags) = 2021 and Lykill = 'XXXX'
select * from Banki where Sedilnumer like 'Arð%' and YEAR(Dags) = 2021
select * from Banki where Tilvisun = '2103942149' and YEAR(Dags) = 2021

delete from Banki where YEAR(dags) = 2020
update Banki
set Lykill = '4160' where Tilvisun = '6206952119' and (Lykill = '3340' or Lykill = 'XXXX') and YEAR(dags) = 2020

update Banki set Lykill = '7640' where Texti = 'Mastercard' and YEAR(dags) = 2020

update banki set Lykill = '4650' where Lykill = '6220' and Upphaed = -900 and YEAR(dags) = 2020

update Banki set Lykill = '3520' where Textalykill = 'N6' and YEAR(dags) = 2021
update Banki set Lykill = '9625' where Sedilnumer like 'Arður%' and YEAR(dags) = 2021
update Banki set Lykill = '4145' where Tilvisun = '6509091270'

update Banki set Lykill = '1100' where Sedilnumer like 'Eg%' and YEAR(dags) = 2021

update Banki set Lykill = '2160' where Tilvisun = '6910191440'
update Banki set Lykill = '9412' where Tilvisun = '4108078740' and YEAR(dags) = 2021
select * from Banki where Tilvisun = '5402696029'
select * from Banki where Upphaed < -1000000 and YEAR(dags) = 2021 and Tilvisun = '5402696029'

select * from Banki where Sedilnumer like 'Útl%' and YEAR(dags) = 2021
update Banki set Lykill = '3380' where Sedilnumer like 'KFC%' and YEAR(dags) = 2021 and Lykill = '4140'
select * from Banki where Lykill = '7815' and YEAR(dags) = 2021
update Banki set Lykill = '9410' where Lykill = '7815' and YEAR(dags) = 2021

select SUM(upphaed) from Banki where YEAR(dags) = 2021
select * from Banki where Tilvisun like '550496%' and YEAR(dags) = 2021

select * from Banki where Dags = '2.26.2021'

select * from Banki where Skyring like 'Netyfirl%'

update Banki set Lykill = '9320'  where Tilvisun like '550496%' and YEAR(dags) = 2021

select SUM(upphaed) from Banki where Texti = 'Símgreiðsla' and YEAR(dags) = 2021


select * from Lyklar where Lykill='7640'

select * from Lyklar where Heiti like 'Annar st%'

update banki set lykill = '1100' where id = '2021-3063'
update banki set lykill = '4140' where id = '2021-2749'
update banki set lykill = '1100' where id = '2021-2743'
update banki set lykill = '9420' where id = '2021-2726'
update banki set lykill = '3380' where id = '2021-2727'
update banki set lykill = '4140' where id = '2021-2666'
update banki set lykill = '1100' where id = '2021-2660'
update banki set lykill = '7101' where id = '2021-2652'
update banki set lykill = '3520' where id = '2021-2616'
update banki set lykill = '3520' where id = '2021-2617'
update banki set lykill = '1100' where id = '2021-2586'
update banki set lykill = '4140' where id = '2021-2585'
update banki set lykill = '4340' where id = '2021-2575'
update banki set lykill = '7640' where id = '2021-2563'
update banki set lykill = '4150' where id = '2021-2533'
update banki set lykill = '4140' where id = '2021-2516'
update banki set lykill = '4115' where id = '2021-2491'
update banki set lykill = '4115' where id = '2021-2487'
update banki set lykill = '4221' where id = '2021-2475'
update banki set lykill = '4221' where id = '2021-2474'
update banki set lykill = '7650' where id = '2021-2451'
update banki set lykill = '4221' where id = '2021-2462'
update banki set lykill = '4221' where id = '2021-2461'
update banki set lykill = '7640' where id = '2021-2448'
update banki set lykill = '1100' where id = '2021-2428'
update banki set lykill = '1100' where id = '2021-2429'
update banki set lykill = '4120' where id = '2021-2424'
update banki set lykill = '1100' where id = '2021-2422'
update banki set lykill = '4160' where id = '2021-2412'
update banki set lykill = '3380' where id = '2021-2408'
update banki set lykill = '4115' where id = '2021-2406'
update banki set lykill = '4115' where id = '2021-2403'
update banki set lykill = '7101' where id = '2021-2398'
update banki set lykill = '7640' where id = '2021-2392'
update banki set lykill = '7640' where id = '2021-2391'
update banki set lykill = '4150' where id = '2021-2387'
update banki set lykill = '1100' where id = '2021-2370'
update banki set lykill = '4150' where id = '2021-2364'
update banki set lykill = '1100' where id = '2021-2340'
update banki set lykill = '4160' where id = '2021-2338'
update banki set lykill = '4120' where id = '2021-2329'
update banki set lykill = '4150' where id = '2021-2325'
update banki set lykill = '9535' where id = '2021-2314'
update banki set lykill = '4115' where id = '2021-2303'
update banki set lykill = '4115' where id = '2021-2306'
update banki set lykill = '7101' where id = '2021-2313'
update banki set lykill = '4150' where id = '2021-2286'
update banki set lykill = '1100' where id = '2021-2280'
update banki set lykill = '4150' where id = '2021-2262'
update banki set lykill = '4120' where id = '2021-2245'
update banki set lykill = '4510' where id = '2021-2246'
update banki set lykill = '1100' where id = '2021-2225'
update banki set lykill = '4160' where id = '2021-2226'
update banki set lykill = '4115' where id = '2021-2216'
update banki set lykill = '4115' where id = '2021-2215'
update banki set lykill = '1100' where id = '2021-2205'
update banki set lykill = '1100' where id = '2021-2209'
update banki set lykill = '1100' where id = '2021-2208'
update banki set lykill = '4150' where id = '2021-2168'
update banki set lykill = '4120' where id = '2021-2165'
update banki set lykill = '3380' where id = '2021-2141'
update banki set lykill = '3380' where id = '2021-2138'
update banki set lykill = '3380' where id = '2021-2137'
update banki set lykill = '4115' where id = '2021-2134'
update banki set lykill = '4115' where id = '2021-2133'
update banki set lykill = '3380' where id = '2021-2132'

6811023020
5402697509
5402696029

select * from Banki where Textalykill = 'N6' and YEAR(dags) = 2021

select * from Banki where lykill = 'XXXX' and YEAR(dags) = 2020 and Faerslulykill = '02' and Textalykill = '01' and tilvisun='5810051050'

select * from banki where YEAR(dags) = 2021 and Faerslulykill = '02' and Textalykill = '01' and Tilvisun = ''

update Banki set Lykill = '8760' where lykill = 'XXXX' and YEAR(dags) = 2020 and Faerslulykill = '02' and Textalykill = '01' and Tilvisun = ''
update Banki set Lykill = '8760' where Id='2020-0071'

select * from purchases where itemno='504767'
select * from Banki where Dags='12.10.2020'
select * from translations
59294974090
update pages set publishedat = '7.7.2021' where id = 58183286922

update items set ShopifyId = '6599020904586' where SGWebshopId like '2b9827a2%'
select * from items where SGWebshopId like '998b5caf%'

select * from items where [Description] like 'QUilted pi%'

select * from Variants where ItemNo = 501386

SELECT ItemNo, Code, [Description], [Description2],
  JSON_VALUE(WebshopJson, '$.name') AS PostCode
from variants
where WebshopJson like '{"id"%'
and JSON_VALUE(WebshopJson, '$.name') = 'DIY gift box set'

select * from Pages where  Handle like '%wrapping%'

SELECT ItemNo, Code, [Description], [Description2],
  JSON_VALUE(WebshopJson, '$.pageData.jsonContent.content.product.name') AS [Name]
from variants
where WebshopJson like '%pageData%jsonContent%'
and JSON_VALUE(WebshopJson, '$.name') = 'DIY gift box set'

update Variants set WebshopJson = replace(WebshopJson, 'pageData:', '"pageData":')
where WebshopJson like '%pageData%jsonContent%'

FROM People
WHERE ISJSON(jsonCol) > 0
  AND JSON_VALUE(jsonCol, '$.info.address.Town') = 'Belgrade'
  AND Status = 'Active'
ORDER BY JSON_VALUE(jsonCol, '$.info.address.PostCode')

select count(*) from items where webshopjson is null

select * from salesdetails where itemno='503019'
select * from purchases where itemno='503435'

select * from Variants where Code = '505983-006'
update Variants set ShopifyId = 6616080449674 where code = '505983-006'
select * from StockCounts where itemno='40024618'
select * from variants where itemno=505619
update Variants set ShopifyPublishingDate = '01.01.1900' where ShopifyPublishingDate is null

select * from pages where handle like '%bunting%'
select * from Pages where PublishedAt > '2.20.2021'
delete from Pages where Id = 79816261770
select * from pages order by publishedat desc
select * from translations

select * from Snidmat where Lykill = 'xxxx'
update Snidmat set Lykill = '7640' where Tilvisun = '4306983549'
select * from Snidmat where Tilvisun = '4709051740'

select max(fk_dagsetning) from sala where fk_shop = 1005

insert into sala (fk_shop, fk_dagsetning, fk_voruflokkur, sala)
select shop, [DATE], IIF(i.[Category] = 'FOOD', 3, 1), SUM(GrossSales)
from SalesDetails s, items i
where Shop=1005
and [Date] >= '12.25.2025'
and i.ItemNo = s.ItemNo
group by Shop, [Date], IIF(i.[Category] = 'FOOD', 3, 1)

delete from prices where startdate > '7.31.2020' and salescode = 'ISLAND'
select * from prices where itemno=40024538
select max([Date]) from salesdetails
delete from salesdetails where [Date] = '08.20.2018'
select *,
(select sum(GrossSales) from sales where sales.itemno=tbl.itemno and year='2018') as grosssales
 from (
select p.itemno, i.[Description], sum(i.price*p.Quantity) as TotalSalesPrice, sum(p.CostAmount) as CostAmount
from purchases p, items i 
where p.[Date] >= '1.1.2018'
and i.ItemNo = p.ItemNo
group by p.itemno, i.[Description]
) as tbl
select max([Date]) from invoices
select * from invoices

select fk_shop, max(fk_dagsetning) from dagsuppgjor
group by fk_shop

select max(Dagsetning) from Vidskiptadagar where fk_shop = 1005
insert into Vidskiptadagar 
select 1005, Dagsetning, 1, 0
from Vidskiptadagar
where fk_shop = 1000 and Dagsetning > '11.1.2025' and Dagsetning <= '12.31.2025'

select count(distinct VariantCode)
from SalesDetails
where [Date] >= '1.1.2025' and [Date] <= '12.31.2025'

select count(*) from dagsuppgjor
select fk_shop, convert(varchar(20), fk_dagsetning, 104), sum(upphaed)
from dagsuppgjor
where fk_dagsetning >= '03.09.2018'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select max([Date]) from invoices
delete from invoices where [Date] > '03.07.2018' and shop=1001

select c.[Name], c.Kennitala, i.Amount, i.CustNo, i.[Date], i.[Time], i.StaffID, i.Shop, i.ReceiptNo 
from invoices i, customers c
where [Date] >= '3.7.2018'
and c.[No] = i.CustNo
and c.Shop = i.Shop
order by name, [Date]

update items set [Group] = RTRIM([Group])
update customers
set Name = 'Reykjavíkurborg' where name = 'Reykjavikuborg'

-- Sala vöru sem borist hefur eftir ákveðinn dag
select *,
--(select sum(tbl.Price*sales.Quantity) from sales where sales.itemno=tbl.itemno) as grosssales,
(select isnull(sum(Quantity), 0) from sales where sales.itemno=tbl.itemno) as SQuantity,
(select isnull(sum(Quantity), 0) from sales where sales.itemno=tbl.itemno and sales.Shop = 1000) as SQSL,
(select isnull(sum(Quantity), 0) from sales where sales.itemno=tbl.itemno and sales.Shop = 1001) as SQKR
 from (
select p.itemno, i.[Category], i.[Group], i.[Description], sum(p.quantity) as Quantity, i.price as Price, sum(i.price*p.Quantity) as TotalSalesPrice, sum(p.CostAmount) as CostAmount, convert(varchar(20), MAX(p.[Date]), 104) as MaxDate
from purchases p, items i 
where p.[Date] > '12.19.2018'
and i.ItemNo = p.ItemNo
--and i.[Description] like 'Oil%'
group by p.itemno, i.[Category], i.[Group], i.[Description], i.price
) as tbl

-- Sala vöru ákveðinn dag
select *,
--(select sum(tbl.Price*sales.Quantity) from sales where sales.itemno=tbl.itemno) as grosssales,
(select isnull(sum(Quantity), 0) from SalesDetails s where s.itemno=tbl.itemno and [Date] >= '1.1.2019' and s.[Date] <= '2.10.2019') as SQuantity,
(select isnull(sum(Quantity), 0) from SalesDetails s where s.itemno=tbl.itemno and s.Shop = 1000 and [Date] >= '1.1.2019' and s.[Date] <= '2.10.2019') as SQSL,
(select isnull(sum(Quantity), 0) from SalesDetails s where s.itemno=tbl.itemno and s.Shop = 1001 and [Date] >= '1.1.2019' and s.[Date] <= '2.10.2019') as SQKR
 from (
select s.itemno, i.[Category], i.[Group], i.[Description], i.Price
from SalesDetails s, items i 
where s.[Date] >= '1.1.2019' --and s.[Date] <= '2.10.2019'
and i.ItemNo = s.ItemNo
group by s.itemno, i.[Category], i.[Group], i.[Description], i.Price
) as tbl


select min([Date]) from purchases
select * from sales

select sum(sala) from sala
where fk_Dagsetning >= '09.15.2016'

select * from items where itemno='40002415'
select * from barcodes where itemno='40002415'

(select GrossSales from sales where sales.itemno=p.itemno) as 

select max([Date]) from purchases

select i.[Description], p.* from 
purchases p, items i
where p.[date] >= '03.14.2018'
and i.itemno = p.itemno

exec turnover 1, '', '10.01.2018', '10.31.2018'

select p.ItemNo, i.[Description], i.CallOff, p.Shop, sum(Quantity) from 
purchases p, items i
where p.[Date] >= '03.01.2018' and p.[Date] <= '06.30.2018'
and i.ItemNo = p.ItemNo
and i.[Category] = 'MINI HOME'
and i.CallOff = 1
group by p.ItemNo, i.[Description], i.CallOff, p.Shop

select * from items where barcode like '5711812343944%'
select * from barcodes where itemno=40005308

select fk_shop, sum(Viðskiptavinir)
from Vidskiptadagar
where dagsetning >= '01.01.2017' and dagsetning <= '10.31.2017'
group by fk_shop

select * from prices where itemno = 40005110
select [Date], [Shop], sum(Quantity) as Items, sum(GrossSales) as TurnoverInclVAT
from salesdetails
group by [Date], [Shop]
order by [Date], [Shop]

select * from dagsuppgjor where fk_dagsetning = '08.11.2018' and fk_shop=1001

select * from variants where itemno = 500000
update variants set olditemno = '40012447' where code='500000-001'

delete from variants where  itemno = 500000 and not code like '500000-%'

select * from barcodes where itemno = 0
select * from salesdetails where itemno like '500334%'

select shop, sum(quantity) from salesdetails where VariantCode = '500000-001' and year([date]) = 2020 group by shop
select shop, sum(quantity) from purchases where VariantCode = '500000-001' and year([date]) = 2020 group by shop

select shop, variantcode, sum(quantity) from salesdetails where itemno = '500000' and year([date]) = 2020 group by shop, variantcode
select shop, sum(quantity) from purchases where itemno = '500000' and year([date]) = 2020 group by shop

select * from items where [description] like '%titanium%'

select sum(upphaed) from banki where year(dags) = 2020

select * from shoptoken
select * from variants where itemno=500042
select * from variants where itemno=40011526
select * from Items where [Description] like 'Acrylic colours%'
update variants set OldItemno = 40011526 where itemno = 500042

delete from Variants where not Code like '%-%' and Code not like '4%'

select * from items where itemno=40024987
select * from variants where not sgwebshopid is null and sgwebshopid > ''
select * from variants where itemno = 501396
select * from purchases where itemno = 501545

update variants set barcode = '' where barcode is null
update variants set SGWebshopId = trim(sgwebshopid)

select * from Variants where Code = '506301-001'
select * from Items where ItemNo='501794'
select * from Prices where SalesCode='ISLAND' and ItemNo='506519'
select * from Variants where SGWebshopId = '6c547f91'
select * from Variants where Code like '501794%'

select MAX(createdat) from Items

select MAX(itemno) from Variants

select p.itemno, i.[Description], convert(varchar(20), p.[Date], 104) as Date, sum(p.quantity) as Quantity
from purchases p, items i
where p.[Date] >= '1.1.2022'
and i.itemno = p.itemno
and i.[Category] = 'FOOD'
group by p.itemno, i.[Description], p.[Date]

select metafields from Pages where Handle like 'woven-tapestry%'

select count(*) from variants where trim(SGWebshopId) > ''
select COUNT(*) from Prices
-- Fyrirspurn fyrir veltutölur
select Man, shop, sum(GrossSales) as TurnoverInclVAT, sum(ExclVAT) as TurnoverExclVat, sum(quantity) as Quantity from
(
select Month([Date]) Man, shop, Quantity, GrossSales, convert(int, round(GrossSales/iif(i.category = 'FOOD', 1.11, 1.24), 0)) as ExclVAT
from SalesDetails s, Items i
where i.ItemNo = s.ItemNo
--and grosssales < 3000000
and ISNUMERIC(s.ItemNo) > 0
--and shop = 1005
--and i.category = 'FOOD'
and [Date] >= '11.01.2025' and [Date] <= '12.31.2025') t
--and Year([Date]) = 2025) t
group by Man, shop
order by Man, shop desc

select Man, shop, sum(GrossSales) as TurnoverInclVAT, sum(ExclVAT) as TurnoverExclVat, sum(quantity) as Quantity from
(
select Month([Date]) Man, shop, Quantity, GrossSales, convert(int, round(GrossSales/iif(i.category = 'FOOD', 1.11, 1.24), 0)) as ExclVAT
from SalesDetails s, Items i
where [Date] >= '11.01.2025' and [Date] <= '11.30.2025'
and i.ItemNo = s.ItemNo
--and grosssales < 3000000
and ISNUMERIC(s.ItemNo) > 0
) t
group by Man, shop
order by Man, shop desc

select max([Date]) from inventory

select * from Variants where SGWebshopId = 'c4b81f7c'

select * from variants where sgwebshopid like '9091a5cb%'
select * from items where sgwebshopid like '9091a5cb%'
select * from variants where itemno='506237'

select * from variants where itemno='506237'
select * from items where ShopifyId = '5051547254922'

update purchases set shop=1001 where [Date] = '6.14.2021' and shop=1000
select * from purchases where itemno=503490
delete from purchases where id in ('9B9898AC-55BD-4365-B38A-F6CF44DCA6FA',
'1231DA36-117A-461B-AFCF-0621C3EDEC33',
'C6CA7C21-C9C3-4E3B-8602-73F94F8ABAEC',
'8918E9AF-BEC2-4410-AFED-381A8C3881F1',
'2EED793C-3BC9-4D88-A1F1-7116687F37D1',
'3DBA258B-C2A9-4A6A-A1ED-DF71E2AE7F98')

exec itemdetails '505907', '01.01.2021'
select * from Purchases where ItemNo = 503044
select * from SalesDetails where ItemNo = '503562'

select * from items where [Group] = 'RIBBONS' and [Description] like '%23%'

select max([Date]) from salesdetails where shop=1005
select * from PickingListItems
select * from Variants where ItemNo= 503044

select * from variants where itemno = 505046
select * from prices where itemno = 505046
select * from prices where itemno >= 500363 and itemno <= 506982
select * from items where itemno > 505046 and itemno < 600000
select max(itemno) from items where createdat >= '2.17.2021' and itemno < 600000
500363 506982
exec toplist '12.1.2020', '12.8.2020', 'ALL', 'All groups', 1005, 0
select * from Invoices where [Date] = '4.1.2020'

select * from items where ItemNo = '501973'

delete from sales where shop = 1005

select shop,SUM(Quantity) from salesDetails where ItemNo='504455' and ISNUMERIC(itemno) > 0
group by shop
update Purchases set [Date] = '2.23.2021' where [Date] = '3.23.2021'

delete from variants
where code in (
select code from variants
group by code
having count(*) > 1
)

select * from purchases where variantcode='501146-007'
select * from salesdetails where variantcode='501146-007'

select * from salesdetails where Year([Date]) >= 2020 and month([Date]) = 8
select * from barcodes where barcode = '5711812353904'
select * from barcodes where itemno=40009243
select * from items  where itemno = 505046
select max(itemno) from items where itemno < 600000
select

select max(grosssales) from salesdetails where [Date]='9.9.2020'
select shop, [Date], sum(grosssales) 
from salesdetails s, items i 
where [Date] >= '3.5.2020' 
and i.itemno = s.itemno
and (i.subgroup like 'DRY FLOWER%')
group by shop, [Date]

update items set subgroup = RTRIM(subgroup)

select * from prices where SalesCode = 'ISLAND' and UnitPrice = 2.68

select * from pages
select * from 

select * from items where subgroup = 'FLOWER' order by itemno
select * from customers where name like 'Sjó%'
select Man, [Shop], sum(GrossSales) as TurnoverInclVAT, sum(ExclVAT) as TurnoverExclVat, sum(quantity) as Quantity from
(
select Month([Date]) Man, iif([Shop] = 1000, 'Smáralind', 'Kringlan') as shop, Quantity, GrossSales, convert(int, round(GrossSales/iif(i.category = 'FOOD', 1.11, 1.24), 0)) as ExclVAT
from SalesDetails s, Items i
where i.ItemNo = s.ItemNo
--and i.category = 'PAINTING'
and grosssales < 3000000
and Year([Date]) = 2020) t
group by Man, [Shop]
order by Man, [Shop] desc

(grosssales) from salesdetails
where year([Date]) = 2019
group by [Date]

delete from salesdetails where grosssales < -1000000
select * from barcodes where barcode = '70734525520'
select max([Date]) from salesdetails

select count(*) from purchases where shop=1000 and [Date] = '01.30.2019'
delete from purchases where [Date] > '5.1.2022'

select max(fk_dagsetning) from dagsuppgjor where fk_shop=1000
select * from dagsuppgjor where fk_dagsetning = '12.20.2018'

delete from stockcounts
select * from  stockcounts where itemno = '40005090'
select [Shop], sum(GrossSales) as TurnoverInclVAT, sum(ExclVAT) as TurnoverExclVat, sum(quantity) as Quantity from
(
select iif([Shop] = 1000, 'Smáralind', 'Kringlan') as shop, Quantity, GrossSales, convert(int, round(GrossSales/iif(i.category = 'FOOD', 1.11, 1.24), 0)) as ExclVAT
from SalesDetails s, Items i
where i.ItemNo = s.ItemNo
and year([Date]) = 2019 and [Date] <= '2.10.2019') t
group by [Shop]
order by [Shop] desc

select convert(varchar(20), Dagsetning, 104) as Dags, iif(fk_shop = 1000, 'Smáralind', 'Kringlan') as Shop, sum(sala) as Sala, sum(ExclVAT) as ExclVAT, Viðskiptavinir
from (
select Dagsetning, d.fk_shop, Viðskiptavinir, convert(int, Sala) as sala, convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.07, 1.255), 0)) as ExclVAT
from vidskiptadagar d, sala s
where dagsetning >= '06.01.2019' and dagsetning <= '06.20.2019'
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
and d.fk_shop in (1000)) as t
group by Dagsetning, fk_Shop, Viðskiptavinir
order by Dagsetning, fk_Shop

select * from where itemno in (
select itemno from items where [description] like '%cake%fork%')
order by [Date] desc

select COUNT(*) from StockCounts where [Date] > '1.1.2022'

select convert(varchar(20), fk_Dagsetning, 104) as Dags, sum(sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select fk_Dagsetning, convert(int, Sala) as sala, convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.07, 1.255), 0)) as ExclVAT
from sala s
where fk_Dagsetning >= '12.01.2019' and fk_Dagsetning <= '12.30.2019') as t
group by fk_Dagsetning
order by fk_Dagsetning

select convert(varchar(20), Dagsetning, 104) as Dags, iif(fk_shop = 1000, 'Smáralind', 'Kringlan') as Shop, sum(sala) as Sala, sum(ExclVAT) as ExclVAT, Viðskiptavinir
from (
select Dagsetning, d.fk_shop, Viðskiptavinir, convert(int, Sala) as sala, convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.11, 1.24), 0)) as ExclVAT
from vidskiptadagar d, sala s
where dagsetning >= '12.01.2019' and dagsetning <= '12.30.2019'
--and s.fk_voruflokkur = 3
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
and d.fk_shop in (1000, 1001)) as t
group by Dagsetning, fk_Shop, Viðskiptavinir
order by Dagsetning, fk_Shop

-- VSK Matur
select fk_Shop, Mon, sum(sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select s.fk_Shop, Month(Dagsetning) as Mon, sum(convert(int, Sala)) as sala, sum(convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.11, 1.24), 0))) as ExclVAT
from vidskiptadagar d, sala s
where year(dagsetning) = 2021
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
and d.fk_shop in (1000, 1001, 1005
and s.fk_voruflokkur != 3
group by s.fk_Shop, Month(Dagsetning)) as t
group by fk_Shop, Mon
order by Mon

select * from variants where itemno = 503008
select * from prices where itemno = 503076

select * from variants where sgwebshopid = 'dd1c0849'

select * from prices where itemno=508644
exec item_inventory 500356

delete from purchases where [Date] = '02.18.2022'
select * from stockvalues where [Description] = 'FLOWER STO'
delete from stockvalues where [Description] = 'FLOWER STO'

select * from Purchases where [Date] = '6.20.2022' and Shop = 1001 and ItemNo = 507110
delete from Purchases where [Date] = '6.20.2022' and Shop = 1001

select * from Barcodes where ItemNo = 510138

select * from Purchases where [Date] = '08.01.2022' order by ItemNo desc
select * from Variants where ItemNo = 506159
select * from Prices where ItemNo = 510237

select * from Banki where YEAR(dags) = 2021 and Kennitala = '1707664669'

select * from Dagsuppgjor where fk_dagsetning = '12.12.2021' and fk_shop = 1001

select * from Items where ItemNo = 510237

select * from Purchases where ItemNo = 510496
delete from Variants where ItemNo = 502882
delete from Prices where ItemNo = 510498

update Items set [Category] = TRIM([Category])
exec Item_Inventory 510498

select * from SalesDetails where Shop = 1000 and VariantCode = '505571-001' order by [Date] desc
select * from Purchases where Shop = 1000 and VariantCode = '505571-001' order by [Date] desc

select i.itemno, i.[Description], 
(select sum(quantity) from purchases where itemno = i.itemno) as Purchases, 
(select sum(quantity) from salesdetails where itemno = convert(varchar(100), i.itemno)) as Sales
from items i
where i.[Group] = 'FLOWER STO'
having purchases != null

select * from pages where handle like '%macram%'
select * from pages where publishedat >= '03.01.2022'
select * from variants where sgwebshopid = 'af89966f'

delete from pages where id = 80837968010

select * from pages where id = 85119893642
select count(*) from pages where publishedat = '05.06.2022'

select * from variants where shopifyid = 5366254469258
update variants set shopifyid = 0, sgwebshopid = null where code = '500088-001'

update pages set publishedat = '05.07.2022' where id = 79749677194

-- Calloff sala
select Shop, Mon, sum(Sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select Shop, Month([Date]) as Mon, sum(convert(int, GrossSales)) as sala, sum(convert(int, round(GrossSales/iif(i.[Category] = 'FOOD', 1.11, 1.24), 0))) as ExclVAT
from salesdetails s, items i
where year([Date]) = 2019
and i.itemno = s.itemno
--and i.calloff = 1
group by Shop, Month([Date])) as t
group by Shop, Mon
order by Mon

select fk_Shop, [Year], sum(sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select s.fk_Shop, Year(Dagsetning) as [Year], sum(convert(int, Sala)) as sala, sum(convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.07, 1.255), 0))) as ExclVAT
from vidskiptadagar d, sala s
where year(dagsetning) >= 2012
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
and d.fk_shop in (1000,1001)
--and s.fk_voruflokkur != 3
group by s.fk_Shop, Year(Dagsetning)) as t
group by fk_Shop, Year
order by Year

select max(itemno) from items where itemno < 84000015
1122
delete from items where itemno > 40022115 and itemno < 84000015

update items
set barcode = null
where itemno > 40022115 and itemno < 84000015

select i.ItemNo, i.[Description], s.Shop, sum(s.Quantity), i.Price
from items i, salesdetails s
where s.[Date] >= '4.1.2019'
and i.ItemNo = s.ItemNo
and i.[Category] = 'PAINTING'
group by s.Shop, i.ItemNo, i.[Description], i.Price

select fk_greidslumati, heiti, sum(upphaed)
from dagsuppgjor d, greidslumatar g
where g.id = d.fk_greidslumati
and fk_dagsetning >= '5.2.2019'
group by fk_greidslumati, heit

select sum(amount) from invoices
where [Date] >= '1.1.2019'

select * from customers where name like '%post%'
select * from invoices where custno in ('1000120000048', '1001220000055')
select * from invoices where custno in ('1000320000001', '1001320000003')
select max([Date]) from invoices

-- VSK Annað - Virðisaukaskattsskýrsla
select Mon, sum(sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select Month(Dagsetning) as Mon, sum(convert(int, Sala)) as sala, sum(convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.11, 1.24), 0))) as ExclVAT
from vidskiptadagar d, sala s
where dagsetning >= '09.01.2025' and dagsetning <= '10.31.2025'
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
and fk_voruflokkur = 3
and d.fk_shop in (1000,1001,1005)
group by Month(Dagsetning)) as t
group by Mon
order by Mon

select * from sala where fk_dagsetning >= '01.01.2025' and fk_shop = 1005 order by fk_dagsetning desc

select * from vidskiptadagar where fk_shop = 1001 and Dagsetning >= '10.1.2025'
insert into Vidskiptadagar (fk_shop, Dagsetning, Viðskiptavinir)
select 1005, Dagsetning, 1
from Vidskiptadagar
where fk_shop = 1001 and Dagsetning >= '10.20.2025'

-- Sala á deildir og mánuði
select Mon, fk_shop, sum(sala) as Sala, sum(ExclVAT) as ExclVAT
from (
select Month(Dagsetning) as Mon, s.fk_shop, sum(convert(int, Sala)) as sala, sum(convert(int, round(Sala/iif(s.fk_voruflokkur = 3, 1.11, 1.24), 0))) as ExclVAT
from vidskiptadagar d, sala s
where dagsetning >= '10.01.2025' and dagsetning <= '10.31.2025'
and fk_dagsetning = dagsetning and s.fk_shop = d.fk_shop
--and fk_voruflokkur = 3
and d.fk_shop in (1000,1001,1005)
group by Month(Dagsetning), s.fk_shop) as t
group by Mon, fk_shop
order by Mon, fk_shop

select * from prices where barcode = '5711812927045'
select * from prices where barcode = '5711812927076'

select * from salesdetails where itemno = 40000167 and [Date] >= '6.1.2025' order by [Date] desc

select convert(varchar(20), [Date], 104), sum(grosssales) 
from salesdetails s, Items i
where s.shop = 1000 
and s.[Date] >= '10.1.2020' and s.[Date] <= '12.31.2020'
and ISNUMERIC(s.itemno) > 0
and i.ItemNo = s.itemno
--and i.[Category] = 'PAINTING'
group by [Date]

select * from variants where code = '500002-001'
select * from items where itemno like '40005%' and [Descripton] like 'Stretch%'
update Variants set OldItemno = '40005090' where Code = '500002-001'

select year([Date]), sum(quantity), sum(grosssales) from salesdetails where itemno in ('40018894','40018895') group by year([Date])

select i.itemno, i.[Description], sum(s.quantity) as q_sales, sum(grosssales) as grosssales,
(select sum(quantity) from purchases p where p.itemno = i.itemno and year([Date]) = 2021) as q_purchases
from salesdetails s, items i
where i.itemno = s.itemno
and ISNUMERIC(s.itemno) > 0
and year(s.[Date]) = 2021
group by i.itemno, i.[Description]

select variantcode, sum(quantity) from salesdetails where itemno='505188' group by variantcode
select variantcode, sum(quantity) from purchases where itemno='505188' group by variantcode

select * from purchases where  itemno='505494' 
select * from salesdetails where  itemno='505188' 

select shop, max(date) from salesdetails group by shop
delete from salesdetails where [Date] >= '8.1.2020'
select * from items where price = 829
select * from salesdetails where itemno=40017337 order by shop, [Date]

select * from salesdetails p
where 0 = (select count(*) from items i
where i.itemno = p.itemno)

select itemno, barcode, count(*)
from barcodes
group by itemno, barcode
having count(*) > 1

select month(fk_dagsetning), sum(upphaed)
from dagsuppgjor s, greidslumatar g
where fk_dagsetning >= '1.1.2020' 
and 
	((fk_dagsetning <= '7.1.2020' and fk_shop = 1001) or (fk_dagsetning <= '7.6.2020' and fk_shop = 1000))
and g.id = fk_greidslumati and fk_greidslumati in (1, 2, 3, 4, 6)
group by month(fk_dagsetning)

select fk_dagsetning, sum(upphaed)
from dagsuppgjor s, greidslumatar g
where fk_dagsetning >= '1.1.2020' 
and 
	((fk_dagsetning <= '7.1.2020' and fk_shop = 1001) or (fk_dagsetning <= '7.6.2020' and fk_shop = 1000))
and g.id = fk_greidslumati and fk_greidslumati in (1, 2, 3, 4, 6)
group by fk_dagsetning
order by fk_dagsetning

select * from dagsuppgjor where fk_dagsetning='7.20.2020'

select * from banki 
update banki
set lykill = kennitala
where year(dags) = 2020 
and upphaed > 0 
and Faerslulykill = '01' 
and Textalykill = '01' 
and tilvisun != '4306023650' 
and tilvisun != '5006830589'
and (len(kennitala) = 10 and ISNUMERIC(kennitala) > 0)
and lykill = 'VLTR'

update banki
set lykill = 'KRTA'
where year(dags) = 2020 
and upphaed > 0 
and Faerslulykill = '01' 
and Textalykill = '01' 
and tilvisun = '4306023650' 

update banki set lykill = '6200' where id = '2020-1025'
update banki set lykill = '6200' where id = '2020-1028'
update banki set lykill = '6200' where id = '2020-1142'
update banki set lykill = '6200' where id = '2020-1256'
update banki set lykill = '6200' where id = '2020-1379'
update banki set lykill = '6200' where id = '2020-1480'
update banki set lykill = '6200' where id = '2020-1491'
update banki set lykill = '6200' where id = '2020-1660'
update banki set lykill = '7650' where id = '2020-0440'

delete from banki where id in ('2020-0044','2020-0937')

select dags, upphaed, skyring from banki where lykill in ('KRTA','7835') order by dags, Sedilnumer
select month(dags), sum(upphaed) from banki where lykill in ('KRTA','7835') group by month(dags)

select * from banki where upphaed between 622000 and 623000

select * from banki where year(dags) = 2020 and sedilnumer in ('3191759','3191760') and texti = 'Innborgun á reikning verslunar'

update banki set lykill = 'KRTA' where year(dags) = 2020 and sedilnumer in ('3191759','3191760') and texti = 'Innborgun á reikning verslunar'
select sum(upphaed) from banki where year(dags) = 2020 and sedilnumer in ('3191759','3191760') and texti = 'Innborgun á reikning verslunar'

select * from banki where year(dags) = 2020 and lykill = '7850' order by dags
select * from banki where year(dags) = 2020 and lykill != '7850' and len(tilvisun) = 10 and len(lykill) = 10 and upphaed > 0 order by dags

select * from banki where year(dags) = 2020 and tilvisun = '7001693759'
select sum(upphaed) from banki where lykill in ('KRTA','7835')
select * from banki where year(dags) = 2020 and lykill = '4211043520'
select * from skuldunautar where numer = '6606012790'

select * from greidslumatar
select * from shops order by id

update dagsuppgjor set fk_shop=1020 where fk_dagsetning >= '01.18.2020' and fk_dagsetning <= '01.19.2020' and fk_shop=1000

select * 
from dagsuppgjor d, greidslumatar g
where fk_dagsetning='01.18.2020' and g.Id = d.fk_greidslumati and fk_shop=1000

select fk_dagsetning, sum(upphaed) from dagsuppgjor
where fk_dagsetning >= '1.1.2020' and fk_dagsetning <= '12.31.2020'
and fk_greidslumati = 9 
group by fk_dagsetning

select * from variants where code = '501979-001'
update variants set ShopifyId = 5373806149770 where code = '501979-001'
select * from variants where ShopifyId=6588285124746
select sum(upphaed) from dagsuppgjor
where fk_dagsetning = '01.18.2020' and fk_shop=1000 fk_dagsetning <= '12.31.2020' 

select * from sala where fk_dagsetning = '1.18.2020'
select sum(upphaed) from dagsuppgjor where fk_dagsetning='1.18.2020' and fk_shop=1000
select sum(sala) from sala where fk_dagsetning='1.18.2020' and fk_shop=1000

update sala set sala = 791176 where fk_dagsetning = '1.18.2020' and fk_shop=1000 and fk_voruflokkur = 1

select [Date], p.ItemNo, Shop, Quantity, CostAmount, VariantCode, [Description], ShopifyId
from purchases p, variants v 
where p.itemno = 500100 
and [date] > '01.01.2021'
and shop = 1000
and v.Code = p.VariantCode
order by [Date]

-- Sales
select p.ItemNo, Shop, sum(Quantity), VariantCode, [Description], ShopifyId
from salesdetails p, variants v 
where p.itemno = '500100'
and [date] > '01.01.2021'
and shop = 1000
and v.Code = p.VariantCode
group by p.ItemNo, Shop, VariantCode, [Description], ShopifyId

-- Purchases
select p.ItemNo, Shop, sum(Quantity), VariantCode, [Description], ShopifyId
from purchases p, variants v 
where p.itemno = '500100'
and [date] > '01.01.2021'
and shop = 1000
and v.Code = p.VariantCode
group by p.ItemNo, Shop, VariantCode, [Description], ShopifyId

select code, barcode, count(*) from variants group by code, barcode having count(*) > 1
select * from variants where itemno= 500000
delete from variants where  itemno=500000 and (description2 is null or Description2 = '')

and fk_greidslumati = 9 and fk_shop=1001
select * from Purchases where itemno = 506014
select max(itemno) from items where itemno between 500000 and 599999
select * from variants where itemno = 506014
select sum(upphaed) from dagsuppgjor
where fk_dagsetning >= '1.1.2020' and fk_dagsetning <= '12.31.2020'
and fk_greidslumati = 9 and fk_shop=1001

select * from banki where upphaed between 393000 and 394000

select sum(upphaed) from dagsuppgjor
where fk_dagsetning >= '12.22.2020' and fk_dagsetning <= '12.31.2020'
and fk_greidslumati = 9 and fk_shop=1001

update skuldunautar set numer = '0000000000' where numer is null

select * from invoices where amount = 31500
select * from customers

select * from banki where dags >= '07.07.2020' and dags <= '08.04.2020' order by dags desc
select dags,sum(upphaed) from banki where dags>='07.01.2020' and dags<='07.31.2020' group by dags

select * from banki where year(dags) = 2020 and tilvisun = '5810051050' and Faerslulykill = '01'
Update banki set lykill = 'XXXX' where id = '2020-1932'

select lykill, count(*) from banki where year(dags) = 2020 /*and upphaed > 0*/ group by lykill order by len(lykill), lykill
select * from banki where year(dags) = 2020 and lykill in ('7815') order by dags
select * from banki where year(dags) = 2020 and upphaed > 0 and dags = '2020-02-28 00:00:00.000'

select * from banki where year(dags) = 2020 and upphaed > 0 and sedilnumer in ('0328852', '0035786') and texti like 'Innborgun á reikning verslunar'
select * from banki where year(dags) = 2020 and upphaed > 0 and sedilnumer in ('3191760', '3191759') and texti like 'Innborgun á reikning verslunar'
update banki set lykill = '7835' where year(dags) = 2020 and sedilnumer in ('3191760', '3191759') and texti like 'Innborgun á reikning verslunar'
update banki set lykill = '7830' where year(dags) = 2020 and sedilnumer in ('0328852', '0035786') and texti like 'Innborgun á reikning verslunar'

select sum(upphaed) from banki where year(dags) = 2020 and id <= '2020-2103'
delete from banki where year(dags) = 2020 and id > '2020-2103'
select sum(upphaed) from dagsuppgjor where fk_dagsetning = '5.1.2020'

select * from greidslumatar
update items
set [Category] = RTRIM([Category]) where [Category] != RTRIM([Category])

select * from items where itemno = '506021'
select * from items where createdat >= '01.1.2021'

select * from greidslumatar
select * from items where vendor = '10620' order by itemno
select * from items where vendor = '11835' order by itemno

select * from barcodes where Barcode = '5711812502501'
select * from variants where itemno='504647'

select * from items where [Description] like 'STORAGE%GLASS%'

select max([Date]) from salesdetails where shop = 1005

WITH CTE AS(
   SELECT itemno, barcode,
       RN = ROW_NUMBER()OVER(PARTITION BY itemno, barcode ORDER BY itemno, barcode)
   FROM barcodes
)
DELETE FROM CTE WHERE RN > 1

select i.[Description], GrossSales/Quantity as ItemPrice, s.* 
from salesdetails s, items i
where GrossSales/Quantity < 20
and quantity > 0
and GrossSales > 0
and s.itemno < 99900000
and i.itemno = s.itemno
order by [Date] desc

-- Statement - til að lesa inn í dagsuppgjör töfluna
select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '12.21.2021'
and fk_shop=1000
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select max(fk_dagsetning) from dagsuppgjor
	
delete from dagsuppgjor where fk_dagsetning='7.15.2020'

select i.[Description], p.* from
items i, purchases p
where i.[Group] like 'CANST%'
and i.[Description] like '%vase%'
and p.itemno = i.itemno
and p.[Date] > '1.1.2019'

select itemno, [Description], Price, sum(Quantity) from
(
select i.itemno, i.[Description], Quantity, convert(bigint, round(GrossSales / Quantity, 0)) as Price 
from salesdetails s, items i 
where [Date] > '1.1.2019'
and s.itemno > 90000000
and s.quantity > 0
and grosssales % quantity > 0
and i.itemno = s.itemno
) t
group by itemno, [Description], Price

select * from salesdetails
where [Date] > '1.1.2019'
and itemno > 90000000
and quantity > 0
and convert(bigint, round(GrossSales / Quantity, 0)) = 4634

select * from items where price = 2675

select * from salesdetails where grosssales > 9000 and grosssales < 10000 and itemno > 90000000 and year([Date]) = 2019
select * from items where price = 579

select i.itemno, i.[Description], sum(GrossSales), sum(Quantity),
(select sum(Quantity) from SalesDetails s where s.Itemno = i.Itemno and s.[Date] >= '12.1.2018' and s.[Date] <= '12.31.2018' and s.shop='1000') as salesSL,
(select sum(Quantity) from SalesDetails s where s.Itemno = i.Itemno and s.[Date] >= '12.1.2018' and s.[Date] <= '12.31.2018' and s.shop='1001') as salesKR
from items i, salesdetails s
where i.[GROUP] = 'STORE INTE'
and s.itemno = i.itemno
and s.[Date] >= '12.1.2018' and s.[Date] <= '12.31.2018'
group by i.itemno, i.[Description]

select p.itemno, i.[description], sum(p.Quantity) as purchases, 
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.[year] = '2017' and s.shop='1000') as salesSL,
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.[year] = '2017' and s.shop='1001') as salesKR
from purchase p
join items i on p.itemno=i.itemno
--where p.[Date] >= '10.1.2017'
where i.[description] like '%sitting%'
group by p.itemno, i.[description]

delete from sala where fk_dagsetning = '11.22.2019'
delete from vidskiptadagar where dagsetning = '11.22.2019'

select i.itemno, i.[Description], sum(GrossSales), sum(Quantity),
(select sum(GrossSales) from SalesDetails s where s.Itemno = i.Itemno and YEAR(s.[Date]) = 2018 and DATEPART(wk, s.[Date]) >= 48 and s.shop='1000') as salesSL,
(select sum(GrossSales) from SalesDetails s where s.Itemno = i.Itemno and YEAR(s.[Date]) = 2018 and DATEPART(wk, s.[Date]) >= 48 and s.shop='1001') as salesKR
from items i, salesdetails s
where i.[GROUP] = 'WALL DECO'
and i.[Description] like 'Frame%'
and s.itemno = i.itemno
and YEAR(s.[Date]) = 2018 and DATEPART(wk, s.[Date]) >= 48 --and [Date] <= '12.3.2018'
group by i.itemno, i.[Description]

select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '1.1.2021'
and fk_shop=1000
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

--Hlutfall ákveðinnar sendingar í 
dags
select shop, sum(grosssales) as sales,
(select sum(grosssales) from salesdetails s2 where s2.itemno = s1.itemno and s2.shop = s1.shop and exists(select count(itemno) from purchases p where p.itemno = s2.itemno and p.[Date] = '11.19.2019')) as aa
from salesdetails s1
where [Date] = '11.21.2019'
group by shop

select d.fk_dagsetning, g.Heiti, SUM(upphaed)
from Dagsuppgjor d, Greidslumatar g
where fk_dagsetning >= '1.1.2021' and fk_dagsetning <= '12.31.2021'
and g.Id = d.fk_greidslumati
group by d.fk_dagsetning, g.heiti
order by fk_dagsetning, g.Heiti

select SUM(upphaed) from dagsuppgjor where fk_dagsetning >= '1.1.2021' and fk_dagsetning <= '12.31.2021'
delete from Dagsuppgjor where fk_dagsetning >= '1.1.2021' and fk_dagsetning <= '12.31.2021'
select COUNT(*) from Dagsuppgjor where fk_dagsetning >= '1.1.2021' and fk_dagsetning <= '12.31.2021'

select * from Dagsuppgjor where fk_dagsetning >= '1.1.2021' and fk_dagsetning <= '12.31.2021' and fk_greidslumati = 17

select * from items where [Description] like '%bed%'

select * from salesdetails where variantcode = ''

select * from purchases

select * from salesdetails where itemno='40023491'

select SUM(quantity) from SalesDetails where VariantCode = '501135-012' and [Date] >= '11.1.2021'
update Heatmap set Amount = Amount * -1 where ItemNo = '501135-012'
select * from Heatmap where ItemNo = '501135-012'

select i.ItemNo, [Description], shop, SUM(quantity)
from items i, SalesDetails s
where [Category] = 'STATIONERY' and [Group] = 'WRITING'
and s.ItemNo = i.ItemNo
and ISNUMERIC(s.itemno) > 0
and year([Date]) = 2020
group by i.ItemNo, [Description], Shop

select * from Heatmap where ItemNo like '5%'

// Splitta sendingu af því gámur gleymdist
select p.PalletNo, p.VariantCode, i.[Description], p.Quantity, p.[Outer], c.CollliId
from Palletitems as p
left outer join Colli c on p.VariantCode = c.Variant
right join Items i on p.ItemNo = i.ItemNo and i.[Category] = 'KITCHEN'
where shop = 1000
and [Date] = '10.20.2025'
and VariantCode in (
select VariantCode from Palletitems
where shop = 1001
and [Date] = '10.20.2025'
and [Drop] = '2543')
order by PalletNo, CollliId, VariantCode

-- Lagerstaða
select shop, i.[Category], sum(quantity * costprice)
from Inventory inv, Items i
where i.ItemNo = inv.ItemNo
group by shop, i.[Category]
order by i.[Category], shop