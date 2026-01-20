exec turnover 1, '', '01.16.2022', '01.16.2022'

select * from sala where fk_dagsetning = '01.16.2022'
select sum(grosssales) from salesdetails where [Date] = '01.16.2022' and shop = 1000

select * from variants where itemno= 501362

select * from items where itemno = 501362

select * from variants where itemno = 501650

select * from purchases where itemno = 501650

select * from palletitems where year([Date]) = 2022

select sum(s.quantity * v.costprice)
from purchases s, variants v, Items i
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'
--and s.shop = 1001
and v.Code = s.VariantCode
and i.ItemNo = v.ItemNo
--and i.[Group] = 'GAMES'

select sum(s.quantity * v.costprice)
from salesdetails s, variants v, Items i
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'
--and s.shop = 1001
and v.Code = s.VariantCode
and i.ItemNo = v.ItemNo
--and i.[Group] = 'GAMES'

select ItemNo, SUM(quantity) from purchases
where [Date] >= '1.1.2021' and [Date] <= '12.31.2021'
and variantcode in (select code from Variants where costprice is null)
group by ItemNo


select * from Items where [Group] = 'FLOWER STO'

select SUM(costprice * quantity)
from StockCounts s, Variants v, Items i
where s.[Date] > '1.1.2022'
and v.Code = s.VariantCode
and i.ItemNo = s.ItemNo
and i.[Group] = 'CANST VASE'

-- Birgðabreytingar innan dags
select convert(varchar(20), s.[Date], 104), SUM((ISNULL(p.quantity, 0) * ISNULL(v.costprice, 0)) - (s.quantity * ISNULL(v.costprice, 0)))
from SalesDetails s
left outer join Purchases p on s.VariantCode = p.VariantCode and s.[Date] = p.[Date]
LEFT outer join Variants v on s.VariantCode = v.Code
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021'
group by s.[Date]

select convert(varchar(20), s.[Date], 104) as [Date], 
	(select ISNULL(sum(p.Quantity * v1.costprice), 0) 
		from Purchases p, Variants v1, Items i
		where p.[Date] = s.[Date] 
		and v1.Code = p.VariantCode 
		and v1.ItemNo = p.ItemNo
		and i.ItemNo = p.ItemNo
		and i.[Group] = 'CANST VASE') -
	SUM(s.quantity * ISNULL(v.costprice, 0)) as [Value]--, SUM(s.grosssales) as grosssales
from SalesDetails s
LEFT outer join Variants v on s.VariantCode = v.Code and s.ItemNo = v.ItemNo
LEFT join Items i on s.ItemNo = i.ItemNo
where s.[Date] >= '1.1.2021' and s.[Date] <= '12.31.2021' 
and ISNUMERIC(s.ItemNo) > 0
and i.[Group] = 'CANST VASE'
group by s.[Date]
order by s.[Date] desc

select * from Variants where ItemNo = 40016450
select * from SalesDetails where ItemNo = '40016450'

select variantcode, costprice, COUNT(*) 
from SalesDetails s, Variants v
where s.[Date] >= '1.1.2021' and [Date] <= '12.31.2021'
and v.Code = s.VariantCode
group by VariantCode, costprice
having COUNT(*) > 1

select * from Variants where itemno = 40024082
select * from Prices where ItemNo = 40024082

select s.VariantCode, SUM(quantity), v.costprice
from SalesDetails s
left outer join Variants v on v.Code = s.VariantCode
where s.[Date] = '1.19.2021'
group by s.VariantCode, v.costprice

select [Location], SUM(v.costprice * s.quantity) * 18
from StockCounts s, Variants v
where s.[Date] > '1.1.2022'
and v.Code = s.VariantCode
and s.[Location] < 2000
group by [Location]

alter table Palletitems
drop column VariantCode varchar(20)

alter table palletitems
add VariantCode varchar(20) not null


select s.ItemNo, i.[Description], SUM(v.costprice * s.quantity) * 20 as [Value]
from StockCounts s, Variants v, items i
where s.[Date] > '1.1.2022'
and v.Code = s.VariantCode
and i.ItemNo = s.ItemNo
and s.[Location] < 3000
group by s.ItemNo, i.[Description]

insert into variants (Code, [Description], ItemNo, Barcode, Id)
(
select VariantCode, i.[Description], s.ItemNo, i.Barcode, NEWID() 
from stockcounts s, items i
where
[Date] > '1.1.2022'
and 0 = (select count(*) from variants where code = variantcode)
and i.ItemNo = s.ItemNo
and not i.Barcode is null
and s.itemno > 40000000 and s.itemno < 50000000
group by VariantCode, i.[Description], s.ItemNo, i.Barcode
)

insert into variants (Code, [Description], ItemNo, Barcode, Id)
(
select VariantCode, i.[Description], s.ItemNo, i.Barcode, NEWID() 
from SalesDetails s, items i
where
[Date] >= '1.1.2021' and [Date] <= '12.31.2021'
and ISNUMERIC(s.itemno) > 0
and 0 = (select count(*) from variants where code = variantcode)
and i.ItemNo = s.ItemNo
and not i.Barcode is null
and s.itemno > 40000000 and s.itemno < 50000000
group by VariantCode, i.[Description], s.ItemNo, i.Barcode
)

select * from variants where shopifyid = 6767398879370

select * 
from SalesDetails s, Items i
where s.[Date] = '3.6.2022'
and ISNUMERIC(s.itemno) > 0
and i.ItemNo = s.ItemNo
and i.[Category] = 'FURNITURE'
and s.Shop = 1001

select * from PickingLists order by CreatedAt desc
exec Item_Inventory 507572

select sum(quantity) from purchases where variantcode = '501146-007' and [Date] > '1.1.2022'
select sum(quantity) from salesdetails where variantcode = '501146-007' and [Date] > '1.1.2022'
select sum(quantity) from stockcounts where variantcode = '501146-007'
select * from stockcounts where variantcode = '501146-007'
update variants set shopifyid = 6851523608714 where shopifyid = 6767398879370
update variants set itemno = trim(itemno) where itemno != trim(itemno)

select * from Variants where ItemNo = 507025
select * from stockcounts where rtrim(barcode) = '5711812383544'

select * from variants where barcode = '5711812513552'


select * from prices where ItemNo = 505310
select * from Prices where StartDate >= '03.01.2021' and StartDate <= '03.31.2021' and SalesCode = 'SGI-EX'

select * 
from stockcounts
where
[Date] > '1.1.2022'
and 0 = (select count(*) from variants where code = variantcode)
and i.ItemNo = s.ItemNo
and not i.Barcode is null
and s.itemno > 40000000 and s.itemno < 50000000

update variants
set costprice = (select top 1 UnitPrice 
from Prices
where ItemNo = variants.ItemNo
and SalesCode = 'SGI-EX'
and EndDate is null
order by StartDate Desc)
where (costprice is null or costprice = 0)
and itemno > 500000 and itemno < 600000

delete from Stockvalues

select min(startdate) from prices

select *
from stockcounts s, variants v
where s.[Date] > '1.1.2022'
and v.Code = s.VariantCode
and v.costprice is null

select * from variants where code = '40025350-001'

select * from variants where itemno = 40012179

update stockcounts
set variantcode = convert(varchar(20), ItemNo) + '-00' + VariantCode
where [Date] > '1.1.2022'
and LEN(VariantCode) = 
and itemno > 40000000 and itemno < 50000000

select count(*) from stockcounts where [Date] > '1.1.2022'

select s.itemno, SUM(quantity * costprice) as value
from SalesDetails s, Variants v
where s.[Date] >= '2.1.2021' and s.[Date] <= '12.31.2021' and v.Code = s.VariantCode
group by s.itemno
