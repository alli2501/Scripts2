USE [KioskData]
GO

/****** Object:  Table [dbo].[Items]    Script Date: 3.12.2017 01:45:37 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Favourites](
	[Id] [nvarchar](128) NOT NULL,
	[DocumentNo] [nvarchar](255) NULL,
	[ItemNo] [int] NULL,
	[DateFrom] [DateTime] NOT NULL,
	[DateTo] [DateTime] NOT NULL,
	[UserId] [varchar](255) NULL,
	[Version] [timestamp] NOT NULL,
	[CreatedAt] [datetimeoffset](7) NOT NULL,
	[UpdatedAt] [datetimeoffset](7) NULL,
	[Deleted] [bit] NOT NULL,
 CONSTRAINT [PK_dbo.Favourites] PRIMARY KEY NONCLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)
)

GO

select [Status], COUNT(*) from PickingListItems group by [Status]

ALTER TABLE [dbo].[Favourites] ADD  DEFAULT (newid()) FOR [Id]
GO

ALTER TABLE [dbo].[Favourites] ADD  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO

select i.* 
from stockcounts s, items i
where Location = 1234
and i.itemno = s.itemno

select calloff, count(*) from items
group by calloff

select * from items
where calloff = 1 and category='PAINTING'

update items
set calloff = 0 where calloff is null

insert into purchase ([Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount, Deleted)
select [Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount, 0
from purchase$

select fk_shop, max(fk_Dagsetning) from dagsuppgjor
group by fk_shop

delete from dagsuppgjor where fk_Dagsetning >= '6.24.2019'
delete from salesdetails where [Date] >= '11.12.2021'
select shop, max([date]) from salesdetails
group by shop

select * from prices where itemno=503390
select * from salesdetails where itemno = '40020923'

select * from favourites f
where f.createdat > '11.12.2019' and f.createdat < '11.13.2019'

select i.itemno, i.[Description], s.shop, s.[Date], sum(s.quantity)
from favourites f, items i, salesdetails s
where f.createdat > '11.12.2019' and f.createdat < '11.13.2019'
and i.itemno = f.itemno
and s.itemno = f.itemno
and year(s.[Date]) = 2019
group by i.itemno, i.[Description], s.shop, s.[Date]
order by [Date], shop, [Description]

select i.[Description] 
from p, items i
where [Date] = '11.15.2019' and palletno = 900285488
and i.itemno=p.itemno

select itemno, shop, count(*)
from salesdetails 
where [Date] = '11.16.2019'
group by itemno, shop

WITH cte AS (
    SELECT 
        itemno, 
        quantity, 
        grosssales, 
        [Date],
		Shop, 
        ROW_NUMBER() OVER (
            PARTITION BY 
				itemno, 
				quantity, 
				grosssales, 
				[Date],
				Shop 
            ORDER BY 
				itemno, 
				quantity, 
				grosssales, 
				[Date],
				Shop
        ) row_num
     FROM 
        salesdetails
	 WHERE
		[Date] = '11.16.2019'

)
DELETE FROM cte
WHERE row_num > 1;

select 
select * from salesdetails where itemno=40021480

delete from s where [Date] > '5.21.2019' 

select * from purchases where itemno =501761

-- lesa Packinglist inn í Purchases
insert into purchases ([Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount, Deleted)
select [Date], 0, ItemNo, Shop, sum(Quantity), 0, 0, 0
from PalletItems where [Date] > '10.06.2020' 
group by [Date], ItemNo, Shop 

delete from purchases where [Date] >= '5.25.2020'
select * from items where [Group] is null
update items 
set price = (select price from barcodes where itemno = items.itemno and barcode = items.barcode)
where price = 0 or price is null

where [Group] is null

select max([Date]) from salesdetails where shop=1005
select SUM(grosssales) from SalesDetails where [Date] = '11.25.2021' and shop=1005

select max([Date]) from shipments

delete from salesdetails where shop=1001 and [Date] >= '10.09.2018'

delete from purchases where [Date] > '11.2.2018'
update purchases set shop = 1000 where [Date] > '12.2.2018'

update salesdetails
set itemno = replace(itemno, 'IG', '999')
where isnumeric(itemno) <= 0

select * from salesdetails where isnumeric(itemno) = 0
select calloff,count(*) from items group by calloff

delete from sales where [year] >= 2019

select * from Items where ItemNo = 509753
select * from Variants where ItemNo = 509753

delete from FeaturedProducts where [Category] = 'FURNITURE'

select * from Variants where Barcode = '5711812544839'

select * from barcodes

select [Date], sum(costamount)
from purchases 
where [Date] >= '1.1.2020'
group by [Date]

select *
from Customers c, Invoices i
where c.[Name] like 'Kóp%'
and i.CustNo = c.[No]
order by i.[Date] desc

select * from invoices where (custno = '1000320000000' or custno = '1001220000015') and year([Date]) = 2018 order by [Date]
select * from invoices order by [Date] desc
delete from invoices where custno='Invoice'

select * from items where [Description] like '%burnt%'
select * from items where [Description] like 'Notebook%sewing%'

delete from purchases where shop=1000 and [Date] >= '7.3.2019' and [Date] <= '7.10.2019'

select * from invoices where
[Date] >= '1.1.2019' and
0 = (select count(*) from customers
	where [No] = invoices.CustNo
	and shop = invoices.shop)

select sum(amount) 
from invoices i, customers c 
where [Date] >= '1.1.2019' and [Status] = 0
and c.[No] = i.CustNo
and substring(kennitala,1,1) > '3'

select * from invoices

	select * from customers
insert into sales (ItemNo, Quantity, GrossSales, [Year], Shop, Deleted)
select ItemNo, sum(Quantity), sum(GrossSales), Year([Date]), Shop, 0
from SalesDetails
where year([Date]) = 2019
group by ItemNo, Year([Date]), Shop

select * from invoices where receiptno = '0000P10003000036859'
update invoices set [Status] = 3 where receiptno = '0000P10003000036859'

select * from barcodes where itemno = 40004832

select * from items where itemno=40021687
select max(itemno) from items where itemno < 50000000

Select * into countries2  from  countries 
select * from shops
delete from countries where name = 'Denmark'

select * from stockcounts where itemno = 40012447
update voruflokkar set heiti = 'CANDLE' where id = 30
select * from items where searchdescription like 'Light Br%'
select * from greidslumatar

select * from stockcounts
--Topp 10 upphæð
select *, 
(select sum(GrossSales) from SalesDetails where [Date] >= '1.1.2019' and itemno = t2.itemno and shop='1000') as SL,
(select sum(GrossSales) from SalesDetails where [Date] >= '1.1.2019' and itemno = t2.itemno and shop='1001') as KR,
(select sum(Quantity) from StockCounts where itemno = t2.itemno and [Location] < 2000) as SLC,
(select sum(Quantity) from StockCounts where itemno = t2.itemno and [Location] >= 2000) as KRC,
(select sum(Quantity) from Purchases where [Date] >= '1.1.2019' and Shop='1000' and itemno = t2.itemno) as SLP,
(select sum(Quantity) from Purchases where [Date] >= '1.1.2019' and Shop='1001' and itemno = t2.itemno) as KRP
from (
select top 100 *
from (
select i.itemno, i.[Description], SearchDescription, calloff, [Category], [Group], sum(s.GrossSales) as sales, sum(s.Quantity) as Quantity
from salesdetails s, items i
where s.[Date] >= '1.1.2019'
--and i.[Category] = 'MINI HOME'
--and i.[SearchDescription] like '%cornerb%'
and i.itemno = s.itemno
group by i.itemno, i.[Description], SearchDescription, calloff, [Category], [Group]
) t
order by sales desc
) t2
order by sales desc

select * from salesdetails where grosssales > 1000000
delete from salesdetails  where grosssales > 1000000 and itemno=99900007

--Topp 10 stykkjafjöldi
select top 10 *, 
(select sum(Quantity) from SalesDetails where [Date] >= '1.1.2019' and [Date] <= '5.11.2019' and itemno = t.itemno and shop='1000') as SL,
(select sum(Quantity) from SalesDetails where [Date] >= '1.1.2019' and [Date] <= '5.11.2019' and itemno = t.itemno and shop='1001') as KR
from (
select i.itemno, i.[Description], sum(s.Quantity) as sales
from salesdetails s, items i
where s.[Date] >= '1.1.2019' and s.[Date] <= '5.11.2019'
--and i.[Category] = 'PAINTING'
and i.itemno = s.itemno
group by i.itemno, i.[Description]
) t
order by sales desc

--Topp 10 categories
select top 10 *, 
(select sum(GrossSales) from SalesDetails s, items i where [Date] >= '3.1.2019' and [Date] <= '5.15.2019' and i.itemno = s.itemno and i.[Category] = t.[Category] and shop='1000') as SL,
(select sum(GrossSales) from SalesDetails s, items i where [Date] >= '3.1.2019' and [Date] <= '5.15.2019' and i.itemno = s.itemno and i.[Category] = t.[Category] and shop='1001') as KR
from (
select i.[Category], sum(s.GrossSales) as sales
from salesdetails s, items i
where s.[Date] >= '3.1.2019' and s.[Date] <= '5.15.2019'
and i.itemno = s.itemno
group by i.[Category]
) t
order by sales desc

select fk_shop, max(fk_dagsetning) from dagsuppgjor group by fk_shop

select g.heiti, d.fk_greidslumati,sum(d.upphaed)
from dagsuppgjor d, greidslumatar g
where year(fk_dagsetning) = 2018
and id = fk_greidslumati
group by g.heiti, fk_greidslumati

select count(*) from items
select count(*) from items i
where 0 < (select count(*) from sales where itemno = i.itemno)
and 0 < (select count(*) from purchases where itemno = i.itemno)
and itemno < 99000000

select max(itemno) from items where itemno < 90000000
select * from dagsuppgjor where fk_shop=1001 and fk_dagsetning = '12.19.2018' and fk_greidslumati=9
select * from sala where fk_shop=1001 and fk_dagsetning = '12.19.2018'
update sala set sala = 2563691 where fk_shop=1001 and fk_voruflokkur=1 and fk_dagsetning='12.19.2018'
update sala set sala = 183584 where fk_shop=1001 and fk_voruflokkur=3 and fk_dagsetning='12.19.2018'

select * from salesdetails where itemno=40017337
select * from purchases where itemno=40012447
delete from stockcounts where [Date] >= '9.18.2019'
update stockcounts set itemno = 40005096 where location = 1211
select * from stockcounts where itemno=40005096
select * from stockcounts where location = 1211
select max([Date]) from invoices where shop=1001
select * from invoices where [Date] = '2.9.2020'
select * from items where itemno=40011658
SELECT * FROM SALES WHERE ITEMNO=40011658

select c.[Name], i.* 
from invoices i
left outer join customers c on c.[No] = i.CustNo and c.shop = i.shop 
where [Date] >= '1.1.2019' and i.[status] < 10

delete from salesdetails where [Date] > '11.21.2018'

select max(itemno) from items where itemno < 99900000
select max(itemno) from purchases where itemno < 99900000
update items
set category = trim(category)

update dagsuppgjor set fk_greidslumati = 13 where fk_greidslumati = 0
select * from favourites
SELECT p.itemno 
FROM purchases p
LEFT OUTER JOIN items i
  ON (p.itemno=i.itemno) 
  WHERE i.itemno IS NULL

  select * from greidslumatar

select Quantity, GrossSales from salesdetails
where itemno = '40016946'
and year([Date]) = 2019

select [Date], i.itemno, i.[Description], sum(quantity)
from salesdetails s, items i
where s.[Date] >= '1.1.2019'
and s.shop = 1000
and s.itemno = '40005096'
and i.itemno = s.itemno
group by [Date], i.itemno, i.[Description]

SELECT
	YEAR([Date]) as [Year], DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40016946' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Printed gray',
    SUM(CASE WHEN s.itemno = '40017215' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Blue',
    SUM(CASE WHEN s.itemno = '40017216' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Green',
    SUM(CASE WHEN s.itemno = '40018082' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Dark rose',
    SUM(CASE WHEN s.itemno = '40016771' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Grey',
    SUM(CASE WHEN s.itemno = '40016773' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light greyblue',
    SUM(CASE WHEN s.itemno = '40018080' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium green',
    SUM(CASE WHEN s.itemno = '40012216' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Aqua',
    SUM(CASE WHEN s.itemno = '40014789' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Midnight navy',
    SUM(CASE WHEN s.itemno = '40018081' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light brown',
    SUM(CASE WHEN s.itemno = '40012217' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Cactus',
    SUM(CASE WHEN s.itemno = '40019619' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium grey',
    SUM(CASE WHEN s.itemno = '40014786' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Canyon clay',
    SUM(CASE WHEN s.itemno = '40012214' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Grey2',
    SUM(CASE WHEN s.itemno = '40019620' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium blue',
    SUM(CASE WHEN s.itemno = '40018023' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Dark rose 2',
    SUM(CASE WHEN s.itemno = '40012215' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Blue 2',
    SUM(CASE WHEN s.itemno = '40018022' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light rose'
	from salesdetails s, items i
WHERE
    YEAR(s.[Date]) >= 2017
	and s.itemno in (
	'40016946',
	'40017215',
	'40017216',
	'40018082',
	'40016771',
	'40016773',
	'40018080',
	'40012216',
	'40014789',
	'40018081',
	'40012217',
	'40019619',
	'40014786',
	'40012214',
	'40019620',
	'40018023',
	'40012215',
	'40018022'
	)
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	YEAR([Date]), DATEPART(wk, [Date])
ORDER BY 
    YEAR([Date]), DATEPART(wk, [Date]) DESC;

SELECT
	YEAR([Date]) as [Year], DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40016946' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Printed gray',
    SUM(CASE WHEN s.itemno = '40017215' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Blue',
    SUM(CASE WHEN s.itemno = '40017216' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Green',
    SUM(CASE WHEN s.itemno = '40018082' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Dark rose',
    SUM(CASE WHEN s.itemno = '40016771' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Grey',
    SUM(CASE WHEN s.itemno = '40016773' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light greyblue',
    SUM(CASE WHEN s.itemno = '40018080' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium green',
    SUM(CASE WHEN s.itemno = '40012216' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Aqua',
    SUM(CASE WHEN s.itemno = '40014789' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Midnight navy',
    SUM(CASE WHEN s.itemno = '40018081' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light brown',
    SUM(CASE WHEN s.itemno = '40012217' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Cactus',
    SUM(CASE WHEN s.itemno = '40019619' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium grey',
    SUM(CASE WHEN s.itemno = '40014786' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Canyon clay',
    SUM(CASE WHEN s.itemno = '40012214' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Grey2',
    SUM(CASE WHEN s.itemno = '40019620' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Medium blue',
    SUM(CASE WHEN s.itemno = '40018023' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Dark rose 2',
    SUM(CASE WHEN s.itemno = '40012215' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Blue 2',
    SUM(CASE WHEN s.itemno = '40018022' and s.shop = 1001 THEN quantity ELSE 0 END) as 'Light rose'
	from purchases s, items i
WHERE
    YEAR(s.[Date]) >= 2017
	and s.itemno in (
	'40016946',
	'40017215',
	'40017216',
	'40018082',
	'40016771',
	'40016773',
	'40018080',
	'40012216',
	'40014789',
	'40018081',
	'40012217',
	'40019619',
	'40014786',
	'40012214',
	'40019620',
	'40018023',
	'40012215',
	'40018022'
	)
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	YEAR([Date]), DATEPART(wk, [Date])
ORDER BY 
    YEAR([Date]), DATEPART(wk, [Date]) DESC;

SELECT        i.[Category] as temCategory, i.[Group] as ProductGroup, sum(s.GrossSales) as Total, sum(s.Quantity) as TotalQuantity, [Date] as TransDate, shop as fk_shop
FROM          SalesDetails s, Items i
WHERE        (shop = 1000) AND ([Date] = '5.30.2019')
AND			 (i.ItemNo = s.ItemNo)
GROUP BY     s.Shop, s.[Date], i.[Category], i.[Group]

select * from customers
--Strigar
SELECT
	[Date], 
    SUM(CASE WHEN s.itemno = '40005096' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL30X30',
    SUM(CASE WHEN s.itemno = '40005096' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR30X30',
    SUM(CASE WHEN s.itemno = '40005092' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40005092' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40005097' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40005097' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40005088' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL10X10',
    SUM(CASE WHEN s.itemno = '40005088' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR10X10',
    SUM(CASE WHEN s.itemno = '40005093' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL20X20',
    SUM(CASE WHEN s.itemno = '40005093' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR20X20',
    SUM(CASE WHEN s.itemno = '40005117' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL40X40',
    SUM(CASE WHEN s.itemno = '40005117' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR40X40'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2019'
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	[Date]
ORDER BY 
    [Date];

SELECT
	DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40005111' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL20X40',
    SUM(CASE WHEN s.itemno = '40005111' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR20X40',
    SUM(CASE WHEN s.itemno = '40005096' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL30X30',
    SUM(CASE WHEN s.itemno = '40005096' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR30X30',
    SUM(CASE WHEN s.itemno = '40005092' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40005092' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40005097' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40005097' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40005088' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL10X10',
    SUM(CASE WHEN s.itemno = '40005088' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR10X10',
    SUM(CASE WHEN s.itemno = '40005093' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL20X20',
    SUM(CASE WHEN s.itemno = '40005093' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR20X20'
	from salesdetails s, items i
WHERE
    YEAR(s.[Date]) = 2018
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	DATEPART(wk, [Date])
ORDER BY 
    DATEPART(wk, [Date]);

-- Garn
SELECT
	DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40015077' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL30X30',
    SUM(CASE WHEN s.itemno = '40015077' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR30X30',
    SUM(CASE WHEN s.itemno = '40014681' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40014681' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40001016' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18X24',
    SUM(CASE WHEN s.itemno = '40001016' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18X24',
    SUM(CASE WHEN s.itemno = '40015078' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL10X10',
    SUM(CASE WHEN s.itemno = '40015078' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR10X10',
    SUM(CASE WHEN s.itemno = '40017675' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL20X20',
    SUM(CASE WHEN s.itemno = '40017675' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR20X20'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2019'
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	DATEPART(wk, [Date])
ORDER BY 
    DATEPART(wk, [Date]);

-- Bekkir
SELECT
	YEAR([Date]) as [Year], DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40015524' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Grey',
    SUM(CASE WHEN s.itemno = '40015524' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Grey',
    SUM(CASE WHEN s.itemno = '40015527' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Rose',
    SUM(CASE WHEN s.itemno = '40015527' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Rose',
    SUM(CASE WHEN s.itemno = '40015528' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Blue',
    SUM(CASE WHEN s.itemno = '40015528' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Blue',
    SUM(CASE WHEN s.itemno = '40015526' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Green',
    SUM(CASE WHEN s.itemno = '40015526' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Green'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2018'
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	YEAR([Date]), DATEPART(wk, [Date])
ORDER BY 
    YEAR([Date]), DATEPART(wk, [Date]);

-- Klappstólar
SELECT
	YEAR([Date]) as [Year], DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40016696' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Grey',
    SUM(CASE WHEN s.itemno = '40016696' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Grey',
    SUM(CASE WHEN s.itemno = '40016697' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL Rose',
    SUM(CASE WHEN s.itemno = '40016697' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR Rose'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2018'
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	YEAR([Date]), DATEPART(wk, [Date])
ORDER BY 
    YEAR([Date]), DATEPART(wk, [Date]);

-- Frame pine wood
SELECT
	DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40000616' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL24X24Black',
    SUM(CASE WHEN s.itemno = '40000616' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR24X24Black',
    SUM(CASE WHEN s.itemno = '40000618' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL24X24Nature',
    SUM(CASE WHEN s.itemno = '40000618' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR24X24Nature',
    SUM(CASE WHEN s.itemno = '40000620' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL1',
    SUM(CASE WHEN s.itemno = '40000620' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR1',
    SUM(CASE WHEN s.itemno = '40002342' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL2',
    SUM(CASE WHEN s.itemno = '40002342' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR2',
    SUM(CASE WHEN s.itemno = '40013172' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL3',
    SUM(CASE WHEN s.itemno = '40013172' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR3',
    SUM(CASE WHEN s.itemno = '40002691' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL4',
    SUM(CASE WHEN s.itemno = '40002691' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR4',
    SUM(CASE WHEN s.itemno = '40002693' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL5',
    SUM(CASE WHEN s.itemno = '40002693' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR5',
    SUM(CASE WHEN s.itemno = '40002695' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL6',
    SUM(CASE WHEN s.itemno = '40002695' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR6',
    SUM(CASE WHEN s.itemno = '40003663' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL7',
    SUM(CASE WHEN s.itemno = '40003663' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR7',
    SUM(CASE WHEN s.itemno = '40003665' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL8',
    SUM(CASE WHEN s.itemno = '40003665' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR8',
    SUM(CASE WHEN s.itemno = '40003668' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL9',
    SUM(CASE WHEN s.itemno = '40003668' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR9',
    SUM(CASE WHEN s.itemno = '40003717' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL10',
    SUM(CASE WHEN s.itemno = '40003717' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR10',
    SUM(CASE WHEN s.itemno = '40003719' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL11',
    SUM(CASE WHEN s.itemno = '40003719' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR11',
    SUM(CASE WHEN s.itemno = '40003737' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL12',
    SUM(CASE WHEN s.itemno = '40003737' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR12',
    SUM(CASE WHEN s.itemno = '40003739' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL13',
    SUM(CASE WHEN s.itemno = '40003739' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR13',
    SUM(CASE WHEN s.itemno = '40003741' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL14',
    SUM(CASE WHEN s.itemno = '40003741' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR14',
    SUM(CASE WHEN s.itemno = '40003757' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL15',
    SUM(CASE WHEN s.itemno = '40003757' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR15',
    SUM(CASE WHEN s.itemno = '40003759' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL16',
    SUM(CASE WHEN s.itemno = '40003759' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR16',
    SUM(CASE WHEN s.itemno = '40003761' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL17',
    SUM(CASE WHEN s.itemno = '40003761' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR17',
    SUM(CASE WHEN s.itemno = '40016925' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL18',
    SUM(CASE WHEN s.itemno = '40016925' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR18',
    SUM(CASE WHEN s.itemno = '40016926' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL19',
    SUM(CASE WHEN s.itemno = '40016926' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR19'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2018'
	--and s.shop = 1000
	--and s.itemno = '40005096'
	and i.itemno = s.itemno
GROUP BY 
	DATEPART(wk, [Date])
ORDER BY 
    DATEPART(wk, [Date]);

-- Spatula mini, wood& silicone
SELECT
	YEAR([Date]) as [Year], DATEPART(wk, [Date]) as Weeknr, 
    SUM(CASE WHEN s.itemno = '40013372' and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL24X24Black',
    SUM(CASE WHEN s.itemno = '40013372' and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR24X24Black'
	from salesdetails s, items i
WHERE
    s.[Date] >= '1.1.2018'
	and i.itemno = s.itemno
GROUP BY 
	YEAR([Date]), DATEPART(wk, [Date])
ORDER BY 
    YEAR([Date]), DATEPART(wk, [Date]);

SELECT
	2019 as [Year], 1 as Weeknr, 
    SUM(CASE WHEN s.itemno = '40013372' and s.[location] < 2000 THEN quantity ELSE 0 END) as 'SL24X24Black',
    SUM(CASE WHEN s.itemno = '40013372' and s.[location] >= 2000 THEN quantity ELSE 0 END) as 'KR24X24Black'
	from stockcounts s, items i
WHERE
	i.itemno = s.itemno

select YEAR([DATE]) as Year, DATEPART(wk, [Date]) as Week, shop, min([Date]), sum(quantity)
from salesdetails
where itemno='40016753'
group by YEAR([DATE]), DATEPART(wk, [Date]), shop
order by YEAR([DATE]), DATEPART(wk, [Date]), shop

	select [Date], shop, sum(quantity)
	from salesdetails
	where itemno='40012853' -- Spegilss
	group by [Date], shop
	order by shop, [Date]

	select [Date], shop, sum(quantity)
	from salesdetails
	where itemno='40017054' -- Adhesive paper lace
	group by [Date], shop
	order by shop, [Date]

	select [Date], shop, sum(quantity)
	from salesdetails
	where itemno='40001742' -- Rauð kerti
	group by [Date], shop
	order by shop, [Date]

	select * from items where [Description] like 'Giftwrap pap%'
	select [Date], shop, sum(quantity)
	from salesdetails s, items i
	where i.[Description] like '%fir %' -- Gjafapappír
	and s.itemno = i.itemno
	and s.[Date] >= '12.01.2018' and s.[Date] <= '12.31.2018'
	group by [Date], shop
	order by shop, [Date]
	select max([Date]) from salesdetails

	select * from customers where kennitala = '' and [Name] != ''
	select sum(amount) from invoices where [Date] >= '1.1.2020'

	select * from customers order by name
	update customers set name = 'Millifært' where name = 'millifaert'
	update customers set name = 'Dalbær - heimili aldraðra' where kennitala = '5801780229'
	update customers set name = 'Garðabær' where kennitala = '5701696109'
	update customers set name = 'Hafnarfjarðarbær' where kennitala = '5901697579'
	update customers set name = 'Háskóli Íslands' where kennitala = '6001692039'
	update customers set name = 'Heilsugæsla höfuðborgarsvæðisins' where kennitala = '5210050760'
	update customers set name = 'Hjallastefnan' where kennitala = '5405992039'
	update customers set name = 'Katla Dögg Sævaldsdóttir' where kennitala = '2601003270'
	update customers set name = 'Kristín Reynisdóttir' where kennitala = '1707664669'
	update customers set name = 'María Ramos' where kennitala = '2102982239'
	update customers set name = 'Reykjanesbær' where kennitala = '4707942169'
	update customers set name = 'Reykjavíkurborg' where kennitala = '5302697609'
	update customers set name = 'Seltjarnarnesbær' where kennitala = '5602692429'
	update customers set name = 'Síminn' where kennitala = '4602070880'
	update customers set name = 'Þóra Emilsdóttir' where kennitala = '2807637649'
	update customers set name = 'Útilíf' where kennitala = '5805993119'

	update customers set kennitala = '5302692649' where [Name] like 'Rau%' and Kennitala = ''
	select * from invoices where custno='1000320000021'
	select * from customers where  [Name] like 'Hafnarf%'

	select fk_shop, max(fk_dagsetning) from dagsuppgjor
	group by fk_shop
	select max(fk_dagsetning) from dagsuppgjor
	update heatmap set itemno = '40017440' where year([Date]) = 2019
	update heatmap set itemno = 'All' where year([Date]) < 2019
	delete from heatmap where fk_shop > 1001
	select sum(grosssales) from salesdetails
	where itemno = 40017440 and [Date] > '12.1.2019' and shop=1001

	delete from dagsuppgjor where fk_dagsetning >= '12.6.2018'
	select * from heatmap where year([Date]) = 2019 and amount > 99999
	update heatmap set amount = 998 where amount = 99799999999999989
	update heatmap set amount = 792 where amount = 79200000000000011
	update heatmap set amount = 192 where amount = 19800000000000003
	update heatmap set amount = 396 where amount = 39600000000000006
	update heatmap set amount = 984 where amount = 98400000000000011

	update heatmap set amount = 365 where amount = 36500000000000005
	update heatmap set amount = 4042 where amount = 40420000000000005
	update heatmap set amount = 9980 where amount = 99799999999999989


	delete from heatmap where year([Date]) = 2019 and amount < -10000000
	update heatmap set amount = amount * -1 where year([Date]) = 2019
select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '11.25.2019'
and fk_shop=1001
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select * from invoices where [Date] between '1.1.2018' and '12.31.2018' order by shop,[Date],custno,amount
	select shop, max([Date]) from invoices group by shop

	select * from customers where kennitala = '6403944479'
	update customers set name = 'Landsspítalasjóður Íslands' where kennitala= '6403944479'

	select distinct shop, custno from invoices
	where (select count(*) from customers
	where [No] = invoices.custno and shop = invoices.shop) = 0

	select * from invoices where custno='1000220000015'
	select * from customers where [No]='1000320000001'

	delete from invoices where [Date] >= '3.26.2018' and shop=1000
	select * from invoices where amount = 11542

	select Shop, sum(Quantity), sum(GrossSales)
	from salesdetails s, items i
	--where itemno='40012853'
	where i.itemno = s.itemno
	and i.[CATEGORY] = 'CANDLE'
	and [Date] >= '12.26.2017' and [Date] <= '12.31.2017'
	group by Shop
	order by Shop

	select Shop, sum(Quantity), sum(GrossSales)
	from salesdetails s, items i
	--where itemno='40012853'
	where i.itemno = s.itemno
	and [Date] >= '12.01.2017' and [Date] <= '12.24.2017'
	group by Shop
	order by Shop

	select [Date], shop, sum(quantity)
	from salesdetails
	where itemno in ('40016364', '40016366', '40016367', '40016365')
	group by [Date], shop
	order by shop, [Date]

	select * from items where price = 664
	select * from purchases where itemno=40011646
select * from items where itemno = 40016394
select * from barcodes where itemno =	


select max([Date]) from salesdetails where shop=1005
select * from salesdetails where itemno=40016394
select [Date], sum(quantity)
from salesdetails
where itemno in ('40014940', '40014941', '40014939', '40014936')
group by [Date]
order by [Date]

select * from events
insert into events values('10.09.2019', '10.09.2019', 3, 'Kringlukast', 1001)
insert into events values('10.10.2019', '10.10.2019', 3, 'Kringlukast', 1001)
insert into events values('10.11.2019', '10.11.2019', 3, 'Kringlukast', 1001)
insert into events values('10.12.2019', '10.12.2019', 3, 'Kringlukast', 1001)
insert into events values('10.13.2019', '10.13.2019', 3, 'Kringlukast', 1001)
insert into events values('10.14.2019', '10.14.2019', 3, 'Kringlukast', 1001)

delete events where StartDate >= '10.09.2020' and fk_shop = 1001

insert into events values('09.06.2018', '09.06.2018', 3, 'September campaign launch', 1000)
insert into events values('09.07.2017', '09.07.2017', 3, 'September campaign launch', 1001)
insert into events values('09.07.2017', '09.07.2017', 3, 'September campaign launch', 1000)
insert into events values('09.08.2016', '09.08.2016', 3, 'September campaign launch', 1001)
insert into events values('09.08.2016', '09.08.2016', 3, 'September campaign launch', 1000)

select YEAR([DATE]) as Year, DATEPART(wk, [Date]) as Week, sum(quantity)
from salesdetails
where itemno in ('40014940', '40014941', '40014939', '40014936')
group by YEAR([DATE]), DATEPART(wk, [Date])
order by YEAR([DATE]), DATEPART(wk, [Date])

insert into sales (ItemNo, Quantity, GrossSales, [Year], Shop, Deleted)
select ItemNo, Quantity, GrossSales, [Year], Shop, 0
from Sala20180717
where isnumeric(ItemNo) > 0
select max(createdat) from barcodes
select count(*) from barcodes
insert into barcode (Barcode, ItemNo, Variant, Deleted)
select convert(nvarchar, convert(bigint, Barcode)), ItemNo, convert(nvarchar, convert(bigint, VariantCode)), 0 from barcodes

select count(*) from prices where [Ending Date] is null	

select count(*) from prices
select max(fk_dagsetning) from dagsuppgjor where fk_shop=1001
delete from dagsuppgjor where fk_dagsetning >= '09.10.2018'

select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '8.20.2018'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

insert into barcodes (Barcode, ItemNo, Variant, Price, Deleted)
select convert(nvarchar, convert(bigint, Barcode)), [Item No#], convert(nvarchar, convert(bigint, [Variant Code])), [Unit Price], 0 from prices p
where not exists (
select 1 from barcodes b
where b.barcode = convert(nvarchar, convert(bigint, p.barcode)))
and [Ending Date] is null

select * from barcodes b
where not exists (
select 1 from items i
where i.ItemNo = b.ItemNo)

update barcodes
set [Description] = p.[Description]
from ( select [Description], barcode, [Ending Date] from prices p) p
where convert(nvarchar, convert(bigint, p.barcode)) = barcodes.barcode and p.[Ending Date] is null
and barcodes.[Description] is null


select * from prices where 
insert into purchases ([Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount, Deleted)
select [Date], DocumentNo, ItemNo, Shop, Quantity, RemainingQuantity, CostAmount, 0
from "Purchase20180418-1001"

select ItemNo from Purchases
where not itemno in (select itemno from items)
select * from purchases where itemno='40016511'

select p.ItemNo, p.Shop, sum(p.Quantity), sum(p.CostAmount), i.[description] 
from purchases p, items i
where p.[date]='12.14.2017'
and i.ItemNo = p.ItemNo
group by p.ItemNo, p.Shop, i.[description]  

delete from barcode
where not ItemNo in (select itemno from items)

select * from barcode
where itemno=40005092

select * from sales where itemno= 40000519

select p.itemno, i.[description], sum(s.Quantity)
from purchase p, sales s, items i
where s.itemno = p.itemno
and i.itemno = s.itemno
group by p.itemno, i.[description] 

select p.itemno, i.[description], sum(p.Quantity) as purchases, 
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.[year] = '2017' and s.shop='1000') as salesSL,
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.[year] = '2017' and s.shop='1001') as salesKR
from purchase p
join items i on p.itemno=i.itemno
--where p.[Date] >= '10.1.2017'
where i.[description] like '%sitting%'
group by p.itemno, i.[description]

select p.itemno, i.[description], i.Category, i.[Group], sum(p.Quantity) as purchases, 
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.shop='1000') as salesSL,
(select sum(Quantity) from Sales s where s.Itemno = p.Itemno and s.shop='1001') as salesKR
from purchase p
join items i on p.itemno=i.itemno
where p.[Date] >= '1.1.2018'
--where i.[description] like '%sitting%'
group by p.itemno, i.[description], i.Category, i.[Group]

select i.itemno, i.[description], s.Quantity
from purchase p
left outer join sales s on p.itemno=s.itemno
inner join items i on s.itemno=i.itemno
where i.itemno = 40000519

group by p.itemno, i.[description] 

select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '7.8.2018'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select fk_shop, max(fk_dagsetning) from dagsuppgjor
group by fk_shop
delete from dagsuppgjor where fk_dagsetning >= '05.20.2019'

select sum(sala) from sala
where fk_dagsetning >= '6.1.2018' and fk_dagsetning <= '6.30.2018'
and fk_voruflokkur != 3
	select [Date], count(*) from purchases
	group by [Date]
	order by [Date] desc

select count(*) From items where price = 0

update items
set Barcode = (select top 1 Barcode from barcodes where barcodes.itemno = items.itemno)
where Barcode is null

select max([Date]) from salesdetails
update items
set price = (select top 1 price from barcodes where barcodes.barcode = items.barcode)
where price = 0

update barcodes
set barcode = rtrim(barcode)
where barcode != rtrim(barcode)
select * from items where [Description] like gre
select * from prices where salescode = 'SGI-EX'
select * from purchases where itemno=500052
select * from prices where itemno=40022091 and enddate is null
select * from items where itemno=500052
--Reikna álagningu
	select p.itemno, p.[Date], i.UnitCost, i.[Description], i.category, i.price, p.CostAmount, Shop, Quantity, 
	--(cast(CostAmount as float)/cast(Quantity as float)) as Cost,
	--round(cast(i.price as float)/iif(i.category = 'FOOD', 1.11, ), 0) as UnitPrice,
	--(cast(isnull(pr.UnitPrice, i.UnitCost) as float) * isnull(g.Gengi, 17)) as Cost,
	--round(cast(i.price as float)/iif(i.category = 'FOOD', 1.11, 1.24) / (cast(isnull(pr.UnitPrice, i.UnitCost) as float) * isnull(g.Gengi, 17)), 1) as Mult, 
	g.Gengi,
	(select top(1) UnitPrice from prices where ItemNo = p.itemno and DateAdd(day, -3, StartDate) <= p.[Date] and (EndDate is null or EndDate >= p.[Date]) and SalesCode like 'ISLAND%' order by StartDate desc) as SalesPrice,
	(select top(1) UnitPrice from prices where ItemNo = p.itemno and DateAdd(day, -3, StartDate) <= p.[Date] and (EndDate is null or EndDate >= p.[Date]) and SalesCode like 'SGI-EX%' order by StartDate desc) as CostPrice
	--,pr.UnitPrice
	from purchases p, items i, gengi g--, prices pr
	--where [Date] = '1.24.2020'
	where p.itemNo =  40010868
	--where i.[Category] = 'PAINTING'
	--and [Date] >= '6.1.2020'
	--and p.Quantity > 0
	--and CostAmount > 0
	and i.itemno = p.itemno
	and i.[Category] != 'FOOD'
	--and i.UnitCost > 0
	--and pr.UnitPrice > 0
	--and not i.price is null
	and g.Dagsetning = p.[Date]

select *
from purchases p, items i, gengi g, prices pr
	where p.itemNo = 40011896
	and i.itemno = p.itemno
	and g.Dagsetning = p.[Date]
	and pr.ItemNo = p.itemno and pr.StartDate <= p.[Date] and (pr.EndDate is null or pr.EndDate >= p.[Date]) and pr.SalesCode like 'SGI-EX%'

select max(dagsetning) from gengi
select * from gengi where dagsetning >= '8.25.2020'
select * from prices where itemno=40016914

select * from salesdetails where itemno = '501336'
select * from purchases where itemno=501336
select * from items where itemno=501336
select * from items where SGWebshopId = '29a7f047'
select top 1 unitprice from prices where itemno = 40011896 and enddate is null and salescode like 'ISLAND%' order by StartDate desc

select * from prices where itemno=40023712
select * from prices where itemno=505979
select * from items where itemno=505979


select * from prices where itemno = 40011896 and StartDate <= '8.25.2020' and (EndDate IS null or EndDate >= '8.25.2020')
--Uppfæra verð
update items
set price = ISNULL((select top 1 unitprice from prices where itemno = items.itemno and enddate is null and salescode like 'ISLAND%' order by StartDate desc), price)
where
price = 0 or price is null

update items
set unitcost = ISNULL((select top 1 unitprice from prices where itemno = items.itemno and enddate is null and salescode like 'SGI-EX%' order by StartDate desc), price)

	select * from purchases where [Date] = '5.4.2020'

	select * from purchases where [Date] = '2.11.2020'
select month([Date]), sum(GrossSales)
from items i, salesdetails s
where s.[Date] >= '09.01.2018' and s.[Date] <= '10.31.2018'
and i.itemno = s.itemno
and i.[Category] != 'FOOD'
group by month([Date])

	select * from items where [Description] like '%tree%metal%'
select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '9.10.2018'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning


select * from voruflokkar
select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '8.1.2018'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select * from items where itemno = '40000152'

select [Date], sum(quantity)
from salesdetails
where itemno='40012853'
group by [Date]
order by [Date]

select [Date], shop, sum(quantity)
from salesdetails
where itemno in
(
select itemno from items
where [Description] like 'Lollip%'
and CallOff > 0
)
group by [Date], shop
select * from adilar
insert into adilar values('050370-4109', 'Stefán Berg Rafnsson', '9410', null)
insert into adilar values('620988-1039', 'Pappír hf', '2150', null)
insert into adilar values('080689-2419', 'Kolbrún Lilja Torfadóttir', '9410', null)
insert into adilar values('180402-3220', 'Anna Cara Torfadóttir', '9410', null)
insert into adilar values('200901-2070', 'Ástrós Birta Ísold Sigfúsdóttir', '9410', null)
insert into adilar values('050266-5679', 'Brynja Arnardóttir', '4140', null)
insert into adilar values('260100-3270', 'Katla Dögg Sævaldsdóttir', '9410', null)
insert into adilar values('180290-3709', 'Carolin Franziska S. Hanisch', '9410', null)
insert into adilar values('080290-4549', 'Max Robert Hahn', '9410', null)
insert into adilar values('701296-6139', 'Íslandspóstur ohf.', '4430', null)
insert into adilar values('311001-2560', 'Björgvin Árni Júlíusson', '9410', null)
insert into adilar values('430269-0389', 'Birta lífeyrissjóður', '9412', null)
insert into adilar values('640699-9069', 'Lífeyrisauki', '9412', null)
insert into adilar values('660313-0600', 'Lundur fasteignafélag ehf.', '4140', null)
insert into adilar values('420709-0720', 'Lundur farm ehf.', '3345', null)
insert into adilar values('450312-0530', 'Blue Water Shipping ehf.', '2160', null)  
insert into adilar values('560801-2970', 'Flügger ehf.', '4150', null)		
insert into adilar values('681299-2899', 'Félag sumarhúsaeig Halakotsland', '4691', null)  
insert into adilar values('600606-1310', 'Flóahreppur', '4691', null)
insert into adilar values('520269-2669', 'Rarik ohf', '4691', null)
insert into adilar values('560306-1130', 'Orkusalan ehf.', '4691', null)
insert into adilar values('410497-2639', 'K.H.G. þjónustan ehf.', '4340', null)
insert into adilar values('530372-0229', 'Innheimtustofnun sveitarfélaga', '7650', null) 
insert into adilar values('250484-2839', 'Margrét Erla Maack', '3345', null)
insert into adilar values('551298-3029', 'Orkuveita Reykjavíkur', '4110', null)
insert into adilar values('460110-1810', 'Grillvagninn slf.', '3345', null)  
insert into adilar values('200504-2670', 'Steinar Andrason', '9410', null)
insert into adilar values('300804-2090', 'Ari Benediktsson', '9410', null)
insert into adilar values('441096-2249', 'Bergsteinar legsteinagerð ehf.', '4110', null)
insert into adilar values('590184-0209', 'Heilbrigðiseftirlit Hafnf/Kópsv', '7815', null)
insert into adilar values('630217-0830', 'Alfreð ehf.', '3510', null)
insert into adilar values('450599-2209', 'Nettengsl ehf.', '3510', null)
insert into adilar values('151194-2819', 'Björn Árni Jóhannsson', '9410', null)
insert into adilar values('250997-3459', 'Rut Svavarsdóttir', '9410', null) 
insert into adilar values('710798-2229', 'Stólpi-gámar ehf', '2160', null)  	

insert into adilar values('2102982239', 'María Ramos Hilmarsdóttir', '7650', null)  
insert into adilar values('6912973069', 'Rafborg ehf. ', '4240', null) 
insert into adilar values('0406822879', 'Oléna Simon', '9410', null) 
insert into adilar values('4312150390', 'Instamyndir ehf.', '3345', null)   
insert into adilar values('5301170650', 'Reitir - verslun ehf.', '4146', null)  
insert into adilar values('4906952309', 'Neistinn,styrktarf hjartv barna', '4590', null) 
insert into adilar values('5610003280', 'Elko ehf.', '4240', null) 
insert into adilar values('5206901589', 'Verslunartækni ehf.', '4240', null)   
insert into adilar values('4901140250', 'Í boði náttúrunnar ehf.', '4160', null)   
insert into adilar values('5210002790', 'Auðkenni ehf.', '4380', null)  
insert into adilar values('0310012180', 'Ásgrímur Gunnarsson', '9410', null) 
insert into adilar values('1704933979', 'Þórhildur Bogadóttir', '9410', null)   
insert into adilar values('5402696029', 'Ríkisskattstjóri', '4691', null)   
insert into adilar values('6404012220', 'Smjörbolli ehf', '7815', null)  
insert into adilar values('6109091080', 'Rýni endurskoðun ehf.', '510', null) 
insert into adilar values('1806983889', 'Sóley Rún Traustadóttir', '9410', null)  

	insert into snidmat (tilvisun, texti, faerslulykill, textalykill, kennitala, lykill, heiti)
	values('581050', 'Laun', '02', '04', '5810051050', '9410', 'Laun')

select * from adilar where kennitala = '480491-1499'
update adilar set lykill = '4691' where kennitala = '480491-1499'
select * from adilar where lykill = ''

update purchases set Shop = 1000 where [Date] > '12.07.2018'

select * from items where [Description] like 'Box w. button%'
select * from purchases where itemno='40016393'

select i.itemno, i.[Description], sum(GrossSales), sum(quantity)
from salesdetails s, items i 
where [Date] >= '12.01.2018' and [Date] <= '12.07.2018' 
and shop = 1000
and i.itemno = s.itemno
group by i.itemno, i.[Description]

exec sales_month 2018, 9, 1000, 364, 1000, 0
select * from items where barcode='5711812349809'

select * from items
where not itemno in (select itemno from barcodes)
order by barcode

delete from purchases where [Date] = '10.13.2020'
select * from items where [Description] like '%needle%'
--Dagsuppgjör
select convert(varchar(20), fk_dagsetning, 104), sum(upphaed), convert(varchar(20), fk_dagsetning, 104), iif(fk_shop = 1000, 'SL', 'KR') as shop
from dagsuppgjor
where fk_dagsetning >= '5.18.2020'
and fk_greidslumati = 9
group by fk_shop, fk_dagsetning

select s.*, max(p.[Date])
from salesdetails s, purchases p
where year(s.[Date]) = 2018
and p.itemno = s.itemno
and p.[Date] <= s.[Date]
group by s.id, s.itemno, s.[Date], s.Quantity, s.GrossSales, s.Shop, s.[Version], s.CreatedAt, s.UpdatedAt, s.Deleted, s.Price

select * from salesdetails where itemno in
(
select itemno from items where [Description] like '%apron%' and (price = 798 or price = 1182)
)
and quantity > 4
order by [Date]

select fk_dagsetning, sum(upphaed) from dagsuppgjor where fk_dagsetning >= '5.17.2019' --and fk_dagsetning <= '5.13.2019' 
and fk_greidslumati in (2,4,6)
--and fk_greidslumati in (1,3)
--and fk_greidslumati = 9
--and fk_greidslumati = 11
--and fk_shop=1001
group by fk_dagsetning

select fk_greidslumati, sum(upphaed)
from dagsuppgjor
where fk_dagsetning >='1.1.2019'
group by fk_greidslumati

select * from greidslumatar
select fk_shop, max(fk_dagsetning)
from dagsuppgjor
group by fk_shop

select fk_dagsetning, sum(sala)
from sala
where fk_dagsetning >= '1.1.2018' and fk_dagsetning <= '12.31.2018'
group by fk_dagsetning

select sum(sala)
from sala
where fk_dagsetning >= '1.1.2019' and fk_dagsetning <= '5.19.2019'
