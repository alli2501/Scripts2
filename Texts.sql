/****** Object:  StoredProcedure [dbo].[Item_Inventory]    Script Date: 26.1.2022 19:21:52 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




ALTER PROCEDURE [dbo].[Item_Inventory] 
	@itemno varchar(100),
	@date date = '1.1.2022'
AS 
    SET NOCOUNT ON;

--DECLARE @oldItemNo varchar(100);
--SELECT @oldItemNo = OldItemno from Variants
--where ItemNo = @itemno;

--DECLARE @itemno varchar(100) =  '40000416'
--DECLARE @date date = '1.1.2021'
DECLARE @CountDateSL datetime = '1.5.2022';
DECLARE @CountDateKR datetime = '1.10.2022';

DECLARE @inv_table TABLE (
  [Type] varchar(1),
  ItemNo nvarchar(10),
  Code nvarchar(20),
  Barcode nvarchar(255),
  [Description] nvarchar(255),
  [Description2] nvarchar(255),
  OldItemno nvarchar(10),
  SGWebshopId nvarchar(50),
  ShopifyId bigint,
  ShopifypublishingDate date,
  LastSold datetime,
  SL int,
  KR int,
  VV int
);

WITH cte_transactions AS (
SELECT
	'S' as [Type], v.ItemNo, v.Code, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate, 
	MAX(CASE WHEN s.shop < 1005 THEN s.[Date] ELSE '1.1.1900' END) as LastSold,
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1000 THEN quantity * -1 ELSE 0 END) as 'SL',
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1001 THEN quantity * -1 ELSE 0 END) as 'KR',
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1005 THEN quantity * -1 ELSE 0 END) as 'VV'
	from salesdetails s, Variants v
WHERE
    s.[Date] >= @date
	and s.itemno = @itemno
	and v.Code = s.VariantCode
GROUP BY 
	v.Code, v.ItemNo, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate
UNION ALL
SELECT
	'P' as [Type], v.ItemNo, v.Code, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate, 
	null as LastSold,
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1000 THEN quantity ELSE 0 END) as 'SL',
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1001 THEN quantity ELSE 0 END) as 'KR',
    SUM(CASE WHEN s.itemno = @itemno and s.shop = 1005 THEN quantity ELSE 0 END) as 'VV'
	from purchases s, Variants v
WHERE
    s.[Date] >= @date
	and s.itemno = @itemno
	and v.Code = s.VariantCode
GROUP BY 
	v.Code, v.ItemNo, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate
UNION ALL
SELECT
	'C' as [Type], v.ItemNo, v.Code, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate,
	null as LastSold,
    SUM(CASE WHEN s.itemno = @itemno and s.[location] < 2000 THEN quantity ELSE 0 END) as 'SL',
    SUM(CASE WHEN s.itemno = @itemno and s.[location] >= 2000 THEN quantity ELSE 0 END) as 'KR',
    0 as 'VV'
	from stockcounts s, Variants v
WHERE
	s.[Date] > @date
	and s.itemno = @itemno
	AND RTRIM(v.Barcode) = RTRIM(s.Barcode)
GROUP BY 
	v.Code, v.ItemNo, v.Barcode, v.[Description], v.[Description2], v.OldItemno, v.SGWebshopId, v.ShopifyId, v.ShopifyPublishingDate)
--SELECT * FROM cte_transactions

INSERT @inv_table
SELECT [Type], ItemNo, Code, Barcode, [Description], [Description2], OldItemno, SGWebshopId, ShopifyId, ShopifyPublishingDate, LastSold, SL, KR, VV
FROM cte_transactions
where SL != 0 or KR != 0 or VV != 0 or [Type] = 'C';

    update @inv_table
	set SL = SL +
		ISNULL((select sum(quantity)
		from SalesDetails
		where ItemNo = @itemno
		and VariantCode = Code
		and [Date] >= '1.1.2022' and [Date] <= @CountDateSL
		and Shop = 1000), 0)
	where [Type] = 'C' and SL != 0

	update @inv_table
	set KR = KR +
		ISNULL((select sum(quantity)
		from SalesDetails
		where ItemNo = @itemno
		and VariantCode = Code
		and [Date] >= '1.1.2022' and [Date] <= @CountDateKR
		and Shop = 1001), 0)
	where [Type] = 'C' and KR != 0

SELECT Code, ItemNo, Barcode, [Description], [Description2], OldItemno, SGWebshopId, ShopifyId, ShopifyPublishingDate, max(LastSold) as LastSold, sum(SL) as SL, sum(KR) as KR, sum(VV) as VV, SUM(KR+SL+VV) as Total
FROM @inv_table
GROUP BY
	Code, ItemNo, Barcode, [Description], [Description2], OldItemno, SGWebshopId, ShopifyId, ShopifyPublishingDate
--where SL != 0 
KR != 0 or VV != 0 or [Type] = 'C'

GO

select shop, VariantCode,COUNT(*) from SalesDetails where [Date] = '01.24.2022' and itemno = 500000
group by shop,VariantCode

select * from SalesDetails where [Date] = '01.24.2022' and itemno = 500000
delete from SalesDetails where [Date] = '01.24.2022' and CreatedAt >= '1.29.2022'

select * from Vidskiptadagar where YEAR(dagsetning) = 2022

select * from Translations
delete from texts;
delete from productTexts

select * from texts where [Text] like '%<prodTitle>%'

select * from
productTexts p, texts t, Items i
delete from texts

	select COUNT(*) from texts
	select COUNT(*) from productTexts


select [Text], COUNT(*) from texts group by [Text]

select * from texts

select * from texts where [Text] like 'The sister%'

drop table texts
drop table productTexts

create table Texts (
Id int identity(1,1),
[Text] nvarchar(max))

create table productTexts (
TextId int,
[Type] int,
[Language] int,
ShopifyId bigint,
VariantCode varchar(10)
)


select * from Variants where Code = '503051-002'

