select * from SFVariants where SKU = '508642-009'
exec Item_Inventory 508658

select shop, sum(grosssales) from SalesDetails
where [Date] >= '1.1.2022' and [Date] <= '12.31.2022'
group by Shop

exec itemdetails 511115, '1.1.2020'

select fk_shop, sum(sala) as sala, sum(convert(int, round(sala/iif(fk_voruflokkur = 3, 1.11, 1.24), 0))) as ExclVAT from Sala
where fk_dagsetning >= '1.1.2022' and fk_dagsetning <= '12.31.2022'
group by fk_shop

select MAX(fk_dagsetning) from Sala where fk_shop = 1005

select * from Purchases where VariantCode = '513726-001'

select * from Items where ItemNo = 513244

select MAX([Date]) from SalesDetails where Shop = 1005

SELECT        ItemNo, Code, Description, Description2, ShopifyId, JSON_VALUE(WebshopJson, '$.name') AS Name, Barcode
FROM            Variants
WHERE        (WebshopJson LIKE '{"id"%') AND (JSON_VALUE(WebshopJson, '$.name') = 'Wall shelf')

select MAX([Date]) from SalesDetails where Shop = 1005

select MAX([Date]) from Purchases

select * from colli where itemno = 500334
select * from colli where collliid = '801770-999'
select * from sgvariants where itemno = 512845
select * from variants where itemno = 512845

select [Status], count(*)
from sgvariants
group by [Status]

delete from SGVariants where [Status] = 0 and invTotal = 0 and [Title] != 'abc'

select * from lyklar where lykill = '7640' -- Greiðslukort (9324)
select * from lyklar where lykill = '7820' -- Borgun78
select * from lyklar where lykill = '7835' -- Korta
select * from lyklar where lykill = '7836' -- Gjafakort Kringlunnar
select * from lyklar where lykill = '7850' -- Sjóður
select * from lyklar where lykill = '7860' -- Inneignarnótur

select count(*) from SGVariants where [Status] = 0 284502 -634182
select * from SGVariants where [Status] = 0
delete from SGVaselect * from Prices where VariantCode = '518150-001'
riants where [status] = 0 and InvSL <= 0

select * from SGVariants where [Status] = 0 and InvKR > 10
select * from prices where not variantcode is null
update SGVariants set productid = 0 where ProductId = 7680944668810
select * from SFVariants where SKU = '516787-001'
select * from SGVariants where SKU = '516787-001'

delete from SFVariants where  ProductId = 7680944668810

select * from purchases where VariantCode = '513726-005'
exec item_inventory 513726

exec toplist '03.10.2024', '03.23.2024', 'FURNITURE', 'ALL GROUPS', 'ALL'
exec toplist '03.10.2024', '03.23.2024', 'INTERIOR', 'ALL GROUPS', 'ALL'
exec toplist '03.10.2024', '03.23.2024', 'PAINTING', 'ALL GROUPS', 'ALL'
exec toplist '03.10.2024', '03.23.2024', 'HOBBY', 'KNIT - CRO', 'ALL'

exec toplist '12.01.2023', '12.10.2023', 'INTERIOR', 'ALL GROUPS', '1001'
select * from SGVariants where ItemNo = 515767

select * from purchases where ItemNo = 516520

select * from 
select * from Purchases where ItemNo = 516574 order by [Date] desc

select * from SGVariants where ItemNo = 516217

select * from Variants where itemno = 501543

select * from SGVariants where ItemNo = 516574

delete from SGVariants where sku = ''
delete from SGVariants where [Status] = 0 and InvTotal <= 0

update SGVariants set SKU = 'MISSING' where [Title] = 'abc' and [Status] = 0

select [Status], COUNT(*) from SGVariants group by [Status] order by [Status]
select * from SGVariants where [Status] = 0
update SGVariants set [Status] = 0 where sku = '516217-001'

update SGVariants set sku = '516574-001' where SKU = '516573'
update SGVariants set sku = '516574-002' where SKU = '516572'
update SGVariants set InvKR = 24, InvSL = 36, InvTotal = 60 where SKU = '516574-001'
update SGVariants set InvKR = 24, InvSL = 36, InvTotal = 60 where SKU = '516574-002'

delete from SGVariants where [Status] = 0 and SKU = SGWebshopId

update SGVariants set InvSL = 0, InvKR = 0, InvTotal = 0, ProductId = 0, VariantId = 0 where [Status] = 0 and SKU = SGWebshopId

select * from SGVariants where not createdat is null
delete from SGVariants where [Status] = 0 and StatusDescription like '/ie/%'

select * from Items where ItemNo = 515565
select * from SGVariants where SKU = 'a3213533'

select * from sgvariants where SKU = '514002-001'


update SGVariants set [Status] = 6 where [Status] = 0 and SKU = '507820-003'

select * from Purchases where VariantCode = '511170-011'
exec item_inventory 511170

select * from SFVariants where SKU = '510731-001'

select * from Prices where ItemNo = 510355

select MAX([Date]) from SalesDetails where Shop = 1005

select v.Code, v.[Description], v.[Description2], v.costprice
from Purchases p, Variants v
where p.[Date] = '10.2.2023'
and v.Code = p.VariantCode
group by v.Code, v.[Description], v.[Description2], v.costprice

select shop, sum(Quantity * costprice) as Amount
from Purchases p, Variants v
where p.[Date] = '10.2.2023'
and v.Code = p.VariantCode
group by shop

select shop, sum(Quantity * (
select top 1 UnitPrice
from 
)) as Amount
from Purchases p, prices pr
where p.[Date] = '10.2.2023'
and pr.ItemNo = p.ItemNo
group by shop

select max([Date]) from SalesDetails where shop = 1005

select shop, round(sum(sales), 0) as sales from
(
select 
	shop, i.[Category],
	CASE
		WHEN i.[Category] = 'FOOD' THEN sum(GrossSales) / 1.11
    ELSE sum(grosssales) / 1.24
END AS sales
from SalesDetails s, items i
where [Date] >= '10.4.2022' and [Date] <= '12.31.2022'
and i.ItemNo = s.ItemNo
group by shop, i.[Category]
) t
group by shop

select fk_shop, round(sum(sales), 0) as sales from
(
select 
	fk_shop, fk_voruflokkur,
	CASE
		WHEN fk_voruflokkur = 2 THEN sum(Sala) / 1.11
		ELSE sum(Sala) / 1.24
	END AS sales
from Sala s
where fk_Dagsetning >= '1.1.2012' and fk_Dagsetning <= '12.31.2012'
group by fk_shop, fk_voruflokkur
) t
group by fk_shop
order by fk_shop

select * from salesdetails where VariantCode = '514574-003'
select * from SFVariants where SKU = '514574-003'

select * from Variants where ItemNo = 514574

select * from Prices where ItemNo = 512664

select * from Items where CreatedAt >= '8.3.2023' and ItemNo < 800000

update SFVariants set CostPrice = 102.092 where SKU = '510355-003'
alter table sgvariants
add ItemNo int
select max([Date]) from SalesDetails where Shop = 1005

select MAX([Date]) from Purchases
select * from Purchases where [Date] = '12.19.2022' order by VariantCode

select * from SGVariants where ItemNo in (select ItemNo from Items where CreatedAt >= '8.3.2023' and ItemNo < 800000)

delete from SGVariants where itemno = 503052    

update SGVariants set ItemNo = left(SKU, charindex('-', SKU) - 1)

select [Drop], COUNT(*) from Palletitems where [Date] = '12.19.2022' group by [Drop]
select * from Palletitems where [Drop] = '2251'

select * from Palletitems where [Date] = '1.9.2023'
select COUNT(*) from Palletitems where [Date] = '1.9.2023'

select * 
from purchases p, items i
where p.[Date] = '12.19.2022'
and i.ItemNo = p.ItemNo
and i.[Description] like '%Basket%'

exec item_inventory 500047, '1.1.2022'

select * from SGVariants where SKU = '513182-002'
select * from Items where ItemNo = 513182

select v.* from Variants where ItemNo = 513182

select i.ItemNo, v.* from Variants v
left outer join Items i on i.ItemNo = v.ItemNo
where i.ItemNo is null and not v.ItemNo is null

select * from sgvariants where [status] = 1 and ProductId is null
update SGVariants set [Status] = 0 where [status] = 1 and ProductId is null
update SGVariants set ProductId = 0 where ProductId is null

select * from SalesDetails where [Date] = '11.7.2024' and shop = 1005
update SalesDetails set itemno = 510183, VariantCode = '510183-002' where id = 'D9F9B9E7-D406-400B-A892-FD9605A43B5B'

select * from SFVariants where ProductId = 44259537289354

select * from Prices where ItemNo = 513183

update SGVariants
set ProductId = (select top(1) ProductId from SFVariants where SKU = SGVariants.SKU)
where [status] = 1 and ProductId = 0

update SGVariants set DropInfo = '2251' where Title like 'Magnetic canv%'

select * from SFVariants where ProductId = 7612817637514
delete from SFVariants where ProductId = 7612817637514
select * from SGVariants where SKU = '514224-006'
update SGVariants set [Status] = 0 where SKU = '510302-001'

SELECT        ItemNo, Code, Description, Description2, ShopifyId, JSON_VALUE(WebshopJson, '$.name') AS Name, Barcode
FROM            Variants
WHERE        (WebshopJson LIKE '{"id"%') AND (JSON_VALUE(WebshopJson, '$.name') = 'Balloons')

select * from prices where ItemNo = 515042

select * from Invoices where CustNo = '1001120000066'

drop table invoicelines

Create Table InvoiceLines (
Shop int NOT NULL,
POSTerminal varchar(6),
TransactionNo int,
[LineNo] int,
ReceiptNo varchar(50),
Barcode varchar(50),
ItemNo varchar(10),
Price int,
NetPrice decimal,
Quantity int,
VATCode varchar(1),
DiscountAmount int,
CostAmount decimal,
[Date] date,
NETAmount decimal,
VATAmount decimal,
CustNo varchar(255),
StaffID int,
TotalAmount int,
VariantCode varchar(20),
CustomerDiscount int,
SubGroup varchar(30),
 CONSTRAINT [PK_dbo.InvoiceLines] PRIMARY KEY NONCLUSTERED 
(
	[Shop], [POSTerminal], [TransactionNo], [LineNo] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
40024310
0000P1 0001 000{1 {E60
update invoices set [Status] = 2 where ReceiptNo = '0000P10001000380334'

update invoices set CustNo = trim(CustNo) where year([Date]) = 2022

select * from InvoiceLines where ReceiptNo = '0000P10001000417011'
delete from InvoiceLines
select * from invoicelines

insert into Invoices (Amount, CustNo, [Date], StaffID, Shop, ReceiptNo)
select sum(totalamount) * -1 as Amount, CustNo, [Date], StaffID, Shop, ReceiptNo
from InvoiceLines il
where 0 = (select count(*) from invoices where ReceiptNo = il.ReceiptNo)
group by CustNo, [Date], StaffID, Shop, ReceiptNo

select * from invoices where id is null

select * from invoices where [Date] = '6.29.2022'

select * from invoices where year([Date]) = 2022

update invoices set ID = 0 where ID is null
select * from Customers where [No] = '1001120000066'
delete from Customers where [No] = '1001120000066'

select * from Invoices where CustNo = '420269-1299'

select * from Invoices where Amount = 2445

select SUM(Amount) from Invoices where [Date] >= '1.1.2022' and [Status] = 0

select c.[Name], SUM(Amount)
from Invoices i, Customers c
where [Status] = 0 and [Date] >= '1.1.2022'
and c.Shop = i.Shop and c.[No] = i.CustNo
group by c.[Name]

update Customers set [Name] = 'Reykjanesbær' where Kennitala = '4707942169'

insert into Customers values(1001,'1001120000066','Hrafnista Sléttuvegi','5204190470')
select * from Customers where [Name] like 'Borgarb%'
insert into Customers values(1001, '1000120000003', 'Borgarbyggð', '5106942289')

select * from customers where [Name] like 'Fjolsm%'
insert into Customers values (1000, '420269-1299', 'Landsvirkjun', '4202691299')
select * from InvoiceLines where CustNo = '420269-1299'

select * from Customers where [Name] like 'Landsv%'

select * from SGVariants where ProductId = 6658642542730

select * from StockCounts where Barcode like '5711812707616%'
select * from variants where Barcode = '5711812707616'

exec itemvariantdetails '501782-005', '1.1.2020'

select * from SFVariants where ItemNo = 508459

update SGVariants set ProductId = 7549986963594, VariantId = 42370555576458 where SKU = '507691-001'
update SGVariants set ProductId = 7549986963594, VariantId = 42370555543690 where SKU = '507691-003'
update SGVariants set ProductId = 7549986963594, VariantId = 42370555543690 where SKU = '507691-004'

update SFVariants set ProductId = 7549986963594, Id = 42370555576458 where SKU = '507691-001'
update SFVariants set ProductId = 7549986963594, Id = 42370555543690 where SKU = '507691-003'

select * from Prices where Barcode like '5711812707616%'

select * from Pages where Handle like 'honey%'
select * from ItemLookup where VariantCode = '506672-007'
select max([Date]) from SalesDetails where Shop = 1005

select * from Palletitems where VariantCode = '515847-001'
select * from Purchases where ItemNo = 515847

select * from StockCounts where VariantCode = '514247-002'
select * from StockCounts where [Location] = 1240

select * from SGVariants where ItemNo = 507691

delete from Pages where Id = 93369270410

select * from SGVariants where SGWebshopId = 'd42b7cc9'
select * from SalesDetails where ItemNo = 508642 and [Date] = '5.4.2023'

select MAX([Date]) from SalesDetails where shop = 1005
alter table SGVariants
add CreatedAt datetimeoffset

select Shop, COUNT(*) from Purchases where [Date] >= '5.1.2023' group by Shop

select * from Variants where ItemNo = 512093

select * from Palletitems
where [Date] >= '6.1.2023'

select * from Palletitems where [Date] >= '6.19.2023'

select * from SGVariants where ItemNo = 503911

select * from Variants where ItemNo = 509503
exec itemvariantdetails '509503-001', '1.1.2020'

select * from Palletitems where [Date] = '6.19.2023'

select * from pages order by PublishedAt desc

update SGV
set SGV.DropInfo = p.[Drop]
from SGVariants SGV
Inner join
Palletitems p
on SGV.ItemNo = p.ItemNo and p.[Date] >= '01.01.2024' and p.[Drop] > '' -- and p.[Drop] like '2419%'
where (DropInfo = '' or DropInfo is null)

select * from SGVariants where DropInfo >= '2403%'
select * from SGVariants where DropInfo like '2404%'
select * from SGVariants where DropInfo >= '2405%'
select * from SGVariants where DropInfo >= '2406%'
select * from SGVariants where DropInfo >= '2407%'
select * from SGVariants where DropInfo >= '2408%'
select * from SGVariants where DropInfo like '2409%'
select * from SGVariants where DropInfo like '2411%'
select * from SGVariants where DropInfo like '2412%'
select * from SGVariants where DropInfo like '2413%'
select * from SGVariants where DropInfo like '2414%'
select * from SGVariants where DropInfo like '2415%'
select * from SGVariants where DropInfo like '2417%'
select * from SGVariants where DropInfo like '2418%'
select * from SGVariants where DropInfo like '2420%'
select * from SGVariants where DropInfo like '2421%'
select * from SGVariants where DropInfo like '2427%'
select * from SGVariants where DropInfo like '2428%'
select * from SGVariants where DropInfo like '2430%'
select * from SGVariants where DropInfo like '2431%'
select * from SGVariants where DropInfo like '2432%'
select * from SGVariants where DropInfo like '2433%'
select * from SGVariants where DropInfo like '2434%'
select * from SGVariants where DropInfo like '2435%'
select * from SGVariants where DropInfo like '2436%'
select * from SGVariants where DropInfo like '2437%'
select * from SGVariants where DropInfo like '2438%'
select * from SGVariants where DropInfo like '2439%'
select * from SGVariants where DropInfo like '2505%'

select * from Prices where VariantCode = '519435-001'

update 
sele
exec itemno_variants_story '507611-046'

select * from Purchases where VariantCode = '518150-001'
select * from Prices where ItemNo = 515474
select max(StartDate) from Prices
select sku from SGVariants
where 

update SGVariants set [Status] = 0 where DropInfo like '2404%'
select * from SGVariants where sku = '502312-044'
select * from palletitems where variantcode = '502312-044'

select * from SGVariants where SGWebshopId = '9F8E8315'

update SGVariants set SKU = '515767-003', ItemNo = 515767
where SGWebshopId = '9F8E8315' and SKU = '516002-003'
update SGVariants set SKU = '515767-002', ItemNo = 515767
where SGWebshopId = '9F8E8315' and SKU = '516002-002'
update SGVariants set SKU = '515767-001', ItemNo = 515767
where SGWebshopId = '9F8E8315' and SKU = '516002-001'
update SGVariants set StatusDescription = '/da/produkter/bolig/pyntepude-p-ae446977' where SGWebshopId = 'ae446977'

SELECT        SKU, Title, Barcode, Status, StatusDescription, ProductId, VariantId, SGWebshopId, InvSL, InvKR, InvTotal, DropInfo, ItemNo, CreatedAt
FROM            SGVariants
WHERE        (CreatedAt > '2.1.2024')

select * from SGVariants where SGWebshopId = 'ae446977'

select * from Palletitems order by [Date] desc

select MAX([Date]) from Palletitems

update SGVariants set StatusDescription = '/en-gb/products/creativity/art-and-painting-supplies/hobby-paint/watercolour-paint-set-p-1af301e3' where ItemNo = 503911

exec itemvariantdetails '515767-003', '1.1.2018'

select * from Purchases where VariantCode = '513985-003'
select * from Items where ItemNo = 514026       
select * from Variants where ItemNo = 514026       
select * from Prices where ItemNo = 514051

select * from Purchases where ItemNo = 514182  

select * from SGVariants where ProductId = 7590091030666
update SGVariants set VariantId = 42538400252042 where ProductId = 7590091030666 and VariantId = 42538581721226
update SGVariants set VariantId = 42538400284810 where ProductId = 7590091030666 and VariantId = 42538581753994

select * from Purchases where ItemNo = 515012

select * from SGVariants where ProductId = 7754098376842
select * from SGVariants where SKU = '500334-013'
select * from SGVariants where ItemNo = 500334

update SGVariants set ProductId = 7754098376842 where ItemNo = 500334

select * from SGVariants where ProductId = 7590118031498
update SGVariants set ProductId = 7595149197450 where ProductId = 7590118031498

update SGVariants set VariantId = 42557115695242 where VariantId = 42538568024202

select * from SGVariants where CreatedAt >= '8.30.2024'
select * from SGVariants where SKU = '507350-001'
update SGVariants set ProductId = 0, VariantId = 0, [Status] = 0 where SKU = '507350-001'

exec itemvariantdetails '506483-013','1.1.2020'
exec Item_Inventory 506483
select COUNT(*) from Dagsuppgjor where fk_dagsetning >= '1.1.2023'

select * from SGVariants where ItemNo = 514026 

select * from SFVariants where ItemNo = 513727   

update SGVariants set [Status] = 0 where SGWebshopId = '90845c53'

update SFVariants set SGWebshopId = '39e5dd0b' where SGWebshopId = '39e5dd0b'
select COUNT(*) from SGVariants where [Status] = 0
select * from SGVariants where [Status] = 1 and StatusDescription like 'https%'
update SGVariants set [Status] = 0 where sku in ('516574-002', '516574-001', '513726-005', '513726-004')
select * from variants where ItemNo = 516574

select * from Purchases where VariantCode = '514378-001'
select * from prices where ItemNo = 516574

select * from purchases where ItemNo = 516574

select * from Variants where ItemNo = 503777

select * from SGVariants where ItemNo = 516574
select * from Prices where ItemNo = 516574

update SGVariants set [Status] = 98 where [Status] = 0 and ProductId = 0 and VariantId = 0 and InvTotal = 0

select * from StockCounts where VariantCode = '506419-002'

select VariantCode, Barcode, SUM(quantity) from StockCounts
where [Date] > '1.1.2024' and [Location] < 2000 and ItemNo = 500000
group by VariantCode, Barcode

exec itemdetails 512243, '1.1.2018'

select Shop, SUM(quantity)
from Purchases
where [Date] = '12.5.2022'

select * from Palletitems where VariantCode like '510816%'

select * from purchases where VariantCode = '507611-046' order by [Date] desc

select * from Prices where ItemNo = 503041

select Id, Title, SKU, BundleSKU, 
(select SUM(GrossSales) from SalesDetails where VariantCode = BundleSKU and [Date] >= '1.10.2020' and [Date] <= '12.31.2020') as Sales2021,
(select SUM(GrossSales) from SalesDetails where VariantCode = BundleSKU and [Date] >= '1.10.2021' and [Date] <= '12.31.2021') as Sales2021,
(select SUM(GrossSales) from SalesDetails where VariantCode = BundleSKU and [Date] >= '1.1.2022' and [Date] <= '12.31.2022') as Sales2022,
(select 20 * ROUND(SUM(CostPrice * Quantity), 0) from Purchases p, Variants v where VariantCode = BundleSKU and [Date] >= '1.1.2020' and [Date] <= '12.31.2020' and v.Code = p.VariantCode) as Purchase2020,
(select 20 * ROUND(SUM(CostPrice * Quantity), 0) from Purchases p, Variants v where VariantCode = BundleSKU and [Date] >= '1.1.2021' and [Date] <= '12.31.2021' and v.Code = p.VariantCode) as Purchase2021,
(select 20 * ROUND(SUM(CostPrice * Quantity), 0) from Purchases p, Variants v where VariantCode = BundleSKU and [Date] >= '1.1.2022' and [Date] <= '12.31.2022' and v.Code = p.VariantCode) as Purchase2022,
InvSL, InvKR, InvTotal, InvTotal * Price as PriceLeft
from SFVariants
where StatusDescription = 'Jólakúlur'

select SUM(GrossSales) from
SalesDetails s, Items i
where s.[Date] >= '10.01.2022' and s.[Date] <= '12.31.2022'
--and s.Shop = 1000
and i.ItemNo = s.ItemNo
and i.[Category] = 'INTERIOR' and [Group] = 'CBALLS'

update Items
set [Group] = 'CBALLS'
where [Category] = 'INTERIOR' and [Description] like '%ball%' and [Group] != 'CBALLS' and [Group] = 'HOME DECOR' and ([Description] like '%glass ball%' or [Description] like '%christmas%')

select [Group], COUNT(*)
from Items
where [Category] = 'INTERIOR' and [Description] like '%ball%' and [Group] != 'CBALLS'
group by [Group]

select * from Items where [Category] = 'INTERIOR' and [Group] = 'HOME DECOR' and [Description] like '%ball%'

group by [Description], [Category], [Group], [SubGroup]

select SUM(costprice * quantity) from
StockCounts s, Items i, Variants v
where s.[Date] >= '1.01.2022' and s.[Date] <= '1.31.2022'
and i.ItemNo = s.ItemNo
and v.Barcode = s.Barcode
and i.[Category] = 'INTERIOR' and i.[Group] = 'CBALLS'

select * from StockCounts where [Date] >= '1.1.2020' and [Date] <= '1.31.2020'

group by [Description], [Category], [Group], [SubGroup]

select [Category],[GROUP],[SUBGROUP], COUNT(*)
from SFVariants v, Items i
where v.StatusDescription = 'Jólakúlur'
and i.ItemNo = v.ItemNo
group by [Category],[GROUP],[SUBGROUP]

update Items
set [Group] = 'CBALLS'
where ItemNo in
(
	select ItemNo from SFVariants
	where StatusDescription = 'Jólakúlur'
)

exec stockvalue 'CBALLS', 2
delete from Stockvalues where [Description] = 
select * from Stockvalues where [Description] = 'CBALLS' order by [Date]

select MIN([Date]) from Stockvalues where [Description] = 'CBALLS'

delete from Stockvalues where [Value] is null

502685-005

exec stockvalue 'CBALLS', 2, null, 1

select * from Stockvalues where [Description] = '' order by [Date] desc

exec stockvalue '', 1, null, 1

DECLARE @StartDate DATE = '20210101'
  , @EndDate DATE = '20221211'

insert into Stockvalues
SELECT  2, 'CBALLS', 1001, DATEADD(DAY, nbr - 1, @StartDate) as d, 
	(select top 1 [Value] from Stockvalues where [Date] < DATEADD(DAY, nbr - 1, @StartDate) and Shop = 1001 and [Description] = 'CBALLS' order by [Date] desc), 0
FROM    ( SELECT    ROW_NUMBER() OVER ( ORDER BY c.object_id ) AS nbr
          FROM      sys.columns c
        ) nbrs
left outer join stockvalues s on s.[Date] = DATEADD(DAY, nbr - 1, @StartDate) and [Description] = 'CBALLS'
WHERE   nbr - 1 <= DATEDIFF(DAY, @StartDate, @EndDate)
and [Date] is null

select * from Barcodes where ItemNo = 801792
select * from Barcodes where ItemNo = 801785
select * from Palletitems where ItemNo = 505137
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792,'505137-008','505137-008', 1640,0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505138-008','505138-008', 1498, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505139-009','505139-009', 1286, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505140-008','505140-008', 1168, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505141-008','505141-008', 958, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505142-008','505142-008', 838, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505143-007','505143-007', 629, 0)
insert into barcodes(ItemNo, BarCode, Variant, Price, Deleted) values(801792, '505144-008','505144-008', 484, 0)
select * from Prices where ItemNo = 508550

select variantcode, shop, SUM(quantity)
from SalesDetails s
where [Date] >= '11.1.2023'
and ItemNo in (511891, 511892, 500438)
group by VariantCode, shop
order by VariantCode, Shop

select * from Items where ItemNo = 514689
select * from SFVariants where ItemNo = 514689

select * from SalesDetails where VariantCode like '513629%'

select * from SFVariants where ItemNo = 513629

select * from Items where ItemNo = 516618
select * from Purchases where [Date] = '2.6.2023'

select * from Items where [Description] like '%spare%'

select * 
from SFVariants v, Items i
where i.[Group] = 'CARD WRAP'
and v.ItemNo = i.ItemNo
and v.PublishedAt >= '1.1.2023'

select * from SalesDetails where CreatedAt >= '12.5.2023'
delete from SalesDetails where Id = '26E98493-4874-4BD0-88C3-7A96A10E1C36'

select [Date], DATEPART(dw, [Date]) as [Weekday]
from Purchases p
where [Date] >= '1.1.2023'
group by [Date]

select * from Purchases where [Date] = '11.27.2023'

select * from Sala where fk_dagsetning = '12.3.2023'
select * from Vidskiptadagar where Dagsetning = '12.3.2023'

select p.[Date], SUM(p.quantity * v.costprice) as costprice
from Purchases p, Variants v
where p.[Date] >= '9.1.2023'
and v.Code = p.VariantCode
group by p.[Date]
order by p.[Date] desc

-- Sending yfirlit
select p.shop, p.ItemNo, p.VariantCode, i.[Description], i.[Category], i.[Group], v.DropInfo, s.PalletNo, v.ProductId, SUM(p.Quantity) as Quantity, sum(p.Quantity) * (select top 1 UnitPrice
	from Prices pr
	where pr.ItemNo = p.ItemNo
	and SalesCode = 'ISLAND'
	and EndDate is null
	order by StartDate desc
) as TotalSalesPrice,
sum(p.Quantity) * (select top 1 UnitPrice
	from Prices pr
	where pr.ItemNo = p.ItemNo
	and SalesCode = 'SGI-EX'
	and EndDate is null
	order by StartDate desc
) as TotalCostPrice
from Purchases p
LEFT join Items i on p.ItemNo = i.ItemNo
left outer join SGVariants v on p.VariantCode = v.SKU
left outer join Palletitems s on p.VariantCode = s.VariantCode and p.[Date] = s.[Date] and p.Shop = s.shop
where p.[Date] >= '10.14.2024'
group by p.shop, p.ItemNo, p.VariantCode, i.[Description], i.[Category], i.[Group], v.DropInfo, s.PalletNo, v.ProductId
order by s.PalletNo, p.VariantCode

select [Date], count(*) from Purchases where [Date] >= '1.1.2024' group by [Date]
select itemno, sum(quantity) from purchases where [Date] = '02.26.2024' group by ItemNo

exec item_inventory 515535, '1.1.2024', 1

select * from purchases where itemno = 518065 order by [Date] desc

select * from variants where ItemNo = 508977

select * from SFVariants where ItemNo = 508977
select * from SGVariants where ItemNo = 508977
select * from Price where ItemNo = 518150
select * from Prices where ItemNo = 518150

exec Item_Inventory 508977, '1.1.2022'

select * from SGVariants where ItemNo = 511891
select * from SGVariants where [Status] = 0 and title like 'Yarn%'
select * from SGVariants where SGWebshopId = 'xd6b99f5'
update SGVariants set StatusDescription = '/ie/products/creativity/yarn-84-p-xd6b99f5' where SGWebshopId = 'xd6b99f5'
select * from ItemLookup where Barcode = '3911800320205'
select * from Colli where CollliId = '802205-999'
select * from Colli where CollliId = '802167-999'
select * from Colli where CollliId = '801999-999'
select * from Colli where CollliId = '802000-999'
select * from Colli where CollliId = '802033-999'

update Purchases set [Date] = '10.28.2024' where [Date] = '10.26.2024'

select * from Purchases where VariantCode = '507324-001'
select * from Palletitems where VariantCode = '518112-001'
select p.*, i.[Description]
from PalletItems p, Items i
where PalletNo = 921262129
and i.ItemNo = p.ItemNo

801999-999


select * from SalesDetails where VariantCode = '502946-003'
select * from Colli where ItemNo = 504040

select * from ItemLookup where ItemNo = 504146

exec item
exec toplist '12.01.2023', '12.23.2023', 'WRAPPING', 'WRAPPING A', 'ALL'
select * from items where [Group] = 'BEVERAGE'

select * from prices where itemno = 513001

select * from SGVariants where ItemNo = 514698
select * from Items where ItemNo = 514698
select * from items where ItemNo = 515629
select * from Purchases where ItemNo = 515629

select variantcode, sum(quantity)
from stockcounts
where variantcode like '511891%'
and [Date] >= '1.1.2024'
group by variantcode

select [Date], sum(quantity)
from stockcounts
where itemno = 40023659
group by [Date]

select [Date], sum(quantity)
from purchases
where itemno = 40023659
group by [Date]

select year([date]), sum(grosssales)
from salesdetails
where variantcode like '40023659%'
group by year([Date])

select * from salesdetails where variantcode like '40023659%' and year([Date]) = 2023

select * from salesdetails where [Date] >= '1.1.2024' and itemno = 40023659

update salesdetails set variantcode = '40023659-001' where itemno = 40023659

select * from items where itemno = 40023659
select * from purchases where itemno = 40023659

select * from prices where itemno = 40023659
select * From variants where itemno = 40023659
select * from 

select *
from items
where itemno in
(
select distinct itemno
from Purchases
where [Date] >= '1.1.2021' and [Date] <= '12.31.2021'
)
and [Group] = 'FLOWER STO'

505138-008	1498
505139-009	1286
505140-008	1168
505141-008	958
505142-008	838
505143-007	629
505144-008	484

select * from 
select variantcode, s.Barcode, v.[Description], SUM(Quantity), 
	(select sum(quantity) from SalesDetails where trim(VariantCode) = trim(s.VariantCode) and [Date] >= '1.1.2023') as Sold
from StockCounts s, Variants v 
where s.ItemNo = 511197 
and v.Code = s.VariantCode
group by VariantCode, s.Barcode, v.[Description]

exec Item_Inventory 506483, '1.1.2023'
exec itemdetails 512142, '1.1.2020'
select * from SFVariants where ItemNo = 512142

select [Status], count(*) from SFVariants group by [Status] order by [Status]

select * from variants where Code = '508658-008'
select * from StockCounts where VariantCode = '508658-010'
select * from SalesDetails where VariantCode = '508658-008'
select * from Purchases where VariantCode = '508658-008'

select sum(quantity) from salesdetails where VariantCode = '508642-007' and [Date] >= '1.1.2023'

select * from SFVariants where ItemNo = 508642
select * from StockCounts where ItemNo = 508642

select variantcode, s.Barcode, v.Title, SUM(Quantity), InvTotal
from StockCounts s, SFVariants v 
where s.ItemNo = 508642 
and v.SKU = s.VariantCode
group by VariantCode, s.Barcode, v.Title, v.InvTotal


select variantcode, SUM(Quantity) from SalesDetails where ItemNo = 508642 and [Date] >= '1.1.2022' group by VariantCode

select i.[Description], s.* 
from StockCounts s, items i
where [Location] = 2230 
and [Date] > '1.1.2023'
and i.ItemNo = s.ItemNo
and i.[Category] = 'FURNITURE'

exec itemgroup_story 'CANVAS'

select * from sgvariants where itemno = 501495
select * from purchases where [Date] = '5.16.2024'
select SUM(quantity * unitprice) from Purchases where [Date] = '5.16.2024' and Shop = 1001
select COUNT(*) from SGVariants where [Status] = 0

update StockCounts
set [Location] = '1232'
where Id in (
	select s.[Id] 
	from StockCounts s, items i
	where [Location] = 2230 
	and [Date] > '1.1.2023'
	and i.ItemNo = s.ItemNo
	and i.[Category] = 'FURNITURE'
)
select * from StockCounts where [Location] = 1232
select max([Date]) from SalesDetails where shop = 1005

select year([Date]), p.itemno, i.[Description], sum(quantity)
from purchases p, items i
where i.[Group] = 'BATH'
and p.itemno = i.itemno
and p.[Date] >= '1.1.2020'
group by year([Date]), p.itemno, i.[Description]
order by year([Date]), p.itemno

select VariantCode, sum(Quantity)
from StockCounts
where [Date] >= '1.1.2023'
group by VariantCode

update SFVariants
set [Status] = 7,
--InvKR = 0,
 InvSL = (select sum(Quantity) from StockCounts s
			Where s.VariantCode = SKU
			and s.[Date] > '1.1.2023'
			and s.[Location] < 2000
			) -
 (select ISNULL(sum(quantity), 0) from SalesDetails s
			Where s.VariantCode = SKU
			and s.[Date] > '1.3.2023'
			and s.Shop in (1000, 1005)) +
 (select ISNULL(sum(quantity), 0) from Purchases s
			Where s.VariantCode = SKU
			and s.[Date] > '1.3.2023'
			and s.Shop = 1000)
where 0 < (select count(*) from StockCounts s
			Where s.VariantCode = SKU
			and s.[Date] > '1.1.2023'
			and s.[Location] < 2000)

update SFVariants
set [Status] = 7,
InvKR = (select sum(Quantity) from StockCounts s
			Where s.VariantCode = SKU
			and s.[Date] > '1.1.2023'
			and s.[Location] >= 2000
			) -
 (select ISNULL(sum(quantity), 0) from SalesDetails s
			Where s.VariantCode = SKU
			and s.[Date] > '1.4.2023'
			and s.Shop = 1001) +
 (select ISNULL(sum(quantity), 0) from Purchases s
			Where s.VariantCode = SKU
			and s.[Date] > '1.4.2023'
			and s.Shop = 1001)
where 0 < (select count(*) from StockCounts s
			Where s.VariantCode = SKU
			and s.[Date] > '1.1.2023'
			and s.[Location] >= 2000)

update SFVariants
set InvSL = 0
where 0 = (select count(*) from StockCounts s
			Where s.VariantCode = SKU
			and s.[Date] > '1.1.2023'
			and s.[Location] < 2000)
and InvSL != 0
and [Status] = 7

Update SFVariants set InvTotal = InvSL + InvKR where [Status] = 7

select max([Date]) from SalesDetails where shop = 1005

select * from prices where ItemNo = 505536
select * from prices where ItemNo = 505536
top
exec itemdetails 508308, '1.1.2018'
select * from purchases where itemno = 505537
select * from purchases where [Date] = '6.21.2021' and shop = 1000

select * from items where ItemNo = 505537

select i.ItemNo, i.[Description], sum(s.Quantity) as quantity, sum(s.Grosssales) as sales
from SalesDetails s, items i
where i.[Category] = 'INTERIOR' and i.[Group] = 'FLOWER STO'
and s.ItemNo = i.ItemNo
and s.[Date] >= '1.1.2021'
group by i.ItemNo, i.[Description]

from SFVariants SFV
Inner join
Palletitems p
on SGV.ItemNo = p.ItemNo and p.[Date] = '1.9.2023'
where [Status] = 0

update SFVariants
set InvSL = 0
where InvSL < 0
and [Status] != 7

select [Status], count(*) from SFVariants group by [Status]

update SFVariants
set [Status] = 17,
InvSL = (select ISNULL(sum(quantity), 0) * -1 from SalesDetails s
			Where s.VariantCode = SKU
			and s.[Date] > '1.4.2023'
			and s.Shop in (1000, 1005)) +
 (select ISNULL(sum(quantity), 0) from Purchases s
			Where s.VariantCode = SKU
			and s.[Date] > '1.4.2023'
			and s.Shop = 1000)
where [Status] != 7
and 0 < (select count(*) from purchases where VariantCode = SKU and [Date] >= '1.1.2023' and Shop = 1000)

select * from SFVariants
where [Status] = 7
--and 0 < (select count(*) from purchases where VariantCode = SKU and [Date] >= '1.1.2023')
and ItemNo = 501293

select variantcode, sum(quantity) from purchases where VariantCode like '501293%' and [Date] >= '1.1.2022' group by VariantCode
select variantcode, sum(quantity) from StockCounts where VariantCode like '501293%' and [Date] >= '1.1.2023' group by VariantCode

update SFVariants set InvSL = 0 where [Status] = 17

select * from SFVariants where [Status] = 17

select * from SalesDetails where shop = 1005 and [Date] >= '1.1.2023'

update SFVariants set InvTotal = invSL + invKR

select count(*) from SFVariants where InvTotal > 0 and SKU like '4%'
select * from SFVariants where InvTotal > 0 and SKU like '4%'
select * from SFVariants where ItemNo = 508308

select * from stockcounts where itemno = 508642
select variantcode, barcode, sum(quantity)
from StockCounts
where [Location] = 1232 and [Date] >= '1.1.2023'
group by VariantCode, barcode

select * from SFVariants where sku = '505138-004'
select * from StockCounts where VariantCode = '505138-004'

select * from SGVariants where [Status] = 0

select * from SFVariants where ItemNo = 501293

select * from banki where Dags >= '1.1.2022'
select * from banki where Tilvisun = '5101170690'
exec Item_Inventory 506482, '1.1.2023'

select * from SFVariants where ItemNo = 513321
select * from Purchases where variantcode = '500334-015'

select * from SGVariants
where CreatedAt >= '8.4.2023' and InvSL = 0

update SGVariants set ProductId = 0 where CreatedAt >= '8.4.2023'
select * from SGVariants where SKU = '512410-001'

update SFVariants
set InvTotal = (select InvTotal from SGVariants where SKU = SFVariants.SKU)
where SKU in (select SKU from SGVariants
where CreatedAt >= '8.2.2023') and InvTotal = 0

update SGVariants
set InvKR = (select dbo.InventoryOfShop(1001, ItemNo, SKU))
where CreatedAt >= '8.2.2023' and InvKR = 0

update SGVariants
set InvTotal = InvSL + InvKR 
where CreatedAt >= '8.2.2023' and InvTotal = 0

exec Item_Inventory 513321

select dbo.InventoryOfShop(1000, 513321, '513321-002')

select * from items where ItemNo = 515197    
select * from Variants where ItemNo = 515197    
select * from Purchases where ItemNo = 515197    
select * from Prices where ItemNo = 513703    

select * from SGVariants where ItemNo = 515197
update SGVariants set InvSL = 4, InvKR = 4, InvTotal = 8  where ItemNo = 515197
update SGVariants set [Status] = 0 where ItemNo in (515197)
delete from SFVariants where ItemNo in (515197)

exec itemdetails 514922,'1.1.2023'

select d.*, g.Heiti
from Dagsuppgjor d, Greidslumatar g
where fk_dagsetning > '12.01.2023'
and g.Id = d.fk_greidslumati

select fk_dagsetning, SUM(upphaed)
from Dagsuppgjor
where fk_dagsetning >= '11.01.2023'
group by fk_dagsetning

select [Date], SUM(grosssales)
from SalesDetails
where [Date] >= '11.01.2023' and Shop in (1000, 1001)
group by [Date]

select * from SFVariants where ItemNo = 501293    

select month([Date]) as [Month], sum(Grosssales) as [Sales] from SalesDetails where [Date] >= '1.1.2023' and [Date] <= '12.31.2023' and Shop in (1000, 1001) group by month([Date]) order by month([Date])

select month(fk_dagsetning), sum(upphaed) from Dagsuppgjor where fk_dagsetning >= '1.1.2023' group by month(fk_dagsetning) order by month(fk_dagsetning)
update SGVariants 
select [Status], count(*) from SGVariants group by [Status]
update SGVariants set [Status] = 7 where [Status] = 0
delete from SGVariants where [Status] = 0

select * from variants where itemno = 510383
select * from SFVariants where SKU = '509340-001'
select * from SGVariants where SKU = '509340-001'

select * from Purchases where itemno = 500443

select * from Purchases where [Date] >= '2.26.2023' and [Date] <= '3.4.2023'
select * from 

select * from Prices where ItemNo = 514243

exec itemdetails 505921, '1.1.2020'
select * from SGVariants where ItemNo = 514212
select * from Purchases where ItemNo = 514212

select * from SGVariants where 
select MAX([Date]) from Purchases
select * from Purchases where [Date] = '12.4.2023'
select * from Purchases where VariantCode = '507306-003'
delete from Purchases where [Date] = '12.4.2023'

select * from Palletitems where ItemNo > 800000

exec itemdetails 515441, '1.1.2023'

select * from itemlookup where barcode = '8712514082343'

exec Item_Inventory 40015898
select * from StockCounts where ItemNo = 502056
select * from Purchases where ItemNo = 502056

select * from SalesDetails where ItemNo = 40016073 and [Date] >= '1.1.2023'

exec itemvariantdetails '512845-002', '1.1.2023'

select * from prices where ItemNo = 509082

select * from StockCounts where ItemNo = 512845
select * from prices where ItemNo = 514272

select * from SFVariants where ItemNo = 502850

exec itemno_story_month '508642', '01.01.2024'

SELECT        ItemNo, Code, Description, Description2, ShopifyId, JSON_VALUE(WebshopJson, '$.name') AS Name, Barcode
FROM            Variants
WHERE        (WebshopJson LIKE '{"id"%') AND (JSON_VALUE(WebshopJson, '$.name') = 'Basket')

update SGVariants set [Status] = 99 where SKU = '518439-003'
select * from SGVariants where SKU like '518643%'

select english from Translations group by English having COUNT(*) > 1
delete top (1) from Translations
where English in (
select english from Translations group by English having COUNT(*) > 1)

delete from Translations

select * from Translations where Icelandic = ''
update Translations set Icelandic = 'Stærð og þyngd' where English = 'Product dimensions'
update Translations set Icelandic = 'Þyngd' where English = 'Net weight'
update Translations set Icelandic = 'Vörulýsing' where English = 'Product description'
update Translations set Icelandic = '' where English = ''

select * from Banki where Dags = '4.11.2023'
select * from Banki where Lykill in ('7812', '7814')

select MAX(dags) from Banki where Id like '2023%' and Upphaed > 0

select * from Banki where Dags >= '1.1.2023' and Upphaed > 0

insert into Translations values('', '')


where Id like '7746%'

select * from SGVariants where ItemNo = 517328
select * from Purchases where ItemNo = 517328
select * from Prices where ItemNo = 517328

select distinct ItemNo, '|' from SGVariants where [Status] = 0 and 0 = (select COUNT(*) from Prices where ItemNo = SGVariants.ItemNo)
select * from SGVariants where [Status] = 0
delete from  SGVariants where [Status] = 0

delete from SFVariants where ProductId = 8065573519498

select * from SFVariants where ItemNo = 516410
delete from SFVariants where ProductId = 8030927093898
update SGVariants set ProductId = 8030755684490 where ItemNo = 516410
update SGVariants set VariantId = 44748563480714 where SKU = '516410-001'

select * from colli where variant = '509437-006'
select * from barcode where Variant = '509437-006'
select * from purchases where ItemNo = 515990

select * from SGVariants where ProductId = 7716582424714
select * from SFVariants where ProductId = 7680951091338
delete from SFVariants where Id = 42798839070858
516
select * from SGVariants where [Status] = 0
select * from SGVariants where SGWebshopId = '2c3540d'

exec itemno_variants_story '510322'

select i.itemno, i.[Description], Sum(GrossSales) as Sales, sum(QUantity) as Quantity
from SalesDetails s, items i
where s.[Date] >= '6.3.2023' and [Date] <= '6.4.2023'
and s.Shop = 1000
and i.[ItemNo] = s.ItemNo
group by i.ItemNo, i.[Description]
order by sum(GrossSales) desc

exec Shipment '03.05.2024'

update SGVariants set [Status] = 99 where ProductId = 6789642223754 and [Status] = 0

update SGVariants set ProductId = 7680980451466 where ProductId = 7680955875466

select * from SGVariants where SKU = '512845-002'
select * from SFVariants where SKU like '511308%'

select * from SalesDetails where VariantCode = '509800-002'

select * from sgvariants where itemno = 512845
select * from Items where ItemNo = 512845
select * from Variants where ItemNo = 512845
select * from Prices where ItemNo = 512845

select * from variants where itemno = 508642

update SFVariants set ProductId = 7732350419082 where SKU = '513116-006'

select * from Palletitems where ItemNo = 517025
select * from Palletitems where PalletNo = 921245815

exec itemvariantdetails '509800-002', '1.1.2023'

select s.* 
from items i, SFVariants s 
where ([Description] like 'Notebook%A5%' or [Description] like '%A5%Notebook%')
and s.ItemNo = i.ItemNo
and s.InvTotal > 0

select max([Date]) from salesdetails where shop = 1005

select * from salesdetails where itemno = 500159

select * from Variants where ItemNo = 500443
select * from Purchases where ItemNo = 500443 order by [Date] desc

select SUM(grosssales) 
from SalesDetails 
where [Date] >= '12.1.2023' and [Date] < '12.16.2023' and Shop = 1000

select COUNT(*) from SGVariants where [Status] = 0

select * from Purchases where ItemNo = 510672 order by [Date] desc
select * from Items where ItemNo = 510672

select * from Prices where Barcode = '5711812858417'
select * from SGVariants where ItemNo = 510672

exec Item_Inventory 500443, '1.1.2023'
exec itemdetails 500443, '1.1.2022'

select * from SalesDetails

exec itemdetails 506695, '1.1.2019'

select PublishedAt, count(*) from SFVariants where InvTotal > 0 group by PublishedAt
select * from SFVariants where PublishedAt = '1900-01-01 00:00:00.000' and InvTotal > 0

select * from StockCounts where ItemNo = 506695

select * from SalesDetails where VariantCode = '508642-009' order by [Date]
select * from Purchases where VariantCode = '508642-009' order by [Date]

select VariantCode, sum(Quantity) 
from StockCounts 
where [Date] > '1.1.2023' 
and VariantCode like '4%'
group by VariantCode
