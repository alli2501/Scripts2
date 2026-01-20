select * from inventory where barcode is null
update inventory set barcode = '' where barcode is null

select * from colli where itemno = 502234
select * from colli where collliid = '802992-999'

alter table stockcount2026 add Costprice decimal

update stockcount2026
set CostPrice = (select top 1 CostPrice from inventory where inventory.variantcode = stockcount2026.variantcode)

update stockcount2026
set CostPrice = (select top 1 CostPrice from inventory where inventory.itemno = stockcount2026.itemno)
where costprice is null

select shop, sum(quantity * costprice * 20) as [Value]
from stockcount2026
where [Location] = 280
group by shop

select * from stockcount2026 where costprice is null

select variantcode, sum(quantity * costprice * 20) as [Value]
from stockcount2026
where shop = 1001
and [Location] = 280
group by variantcode

select * from stockcount2026 where variantcode = '518716-002'

select * from colli where collliid = '501360-979'

5711812947951
select * from Stockcount2026 where barcode = '5711812344903'
select count(*) from stockcount2026 where costprice = 0

select shop, sum(quantity * costprice) as [Value] from stockcount2026 group by shop
select count(*) from stockcount2026

update stockcount2026 set CostPrice = (select top 1 ISNULL(CostPrice * 20, 0) from inventory where VariantCode = stockcount2026.VariantCode) where CostPrice is null or CostPrice = 0

update stockcount2026 set [Description] = (select ISNULL([Description], '') from Items i where i.ItemNo = stockcount2026.ItemNo) where [Description] is null or [Description] = ''

select * from stockcount2026 where [Description] is null

update stockcount2026 set [Description] = trim([Description])

select * from colli where variant = '522338-001'
select * from items where itemno = 40010395

select * from inventory where barcode = '5711812967041'

select * from prices where itemno = 522581

select * from stockcount2026 where costprice is null

select * from stockcount2026

update stockcount2026
set Costprice = (select top 1 UnitPrice * 20 from Prices where ItemNo = stockcount2026.ItemNo and SalesCode = 'SGI-EX')
where CostPrice is null

select * from barcodelookup where barcode = '4911800985489'
update stockcount2026 
set [Description] = (select [Description] from barcodelookup where barcode = convert(varchar(20), stockcount2026.barcode))
where [Description] is null

select * from prices where barcode = '5711812344903'

select * from stockcount2026 where barcode = '5711812967041'

alter table Stockcount2026 add [Description] varchar(100)



delete from stockcount2026
select * from prices where itemno = 502798

update stockcount2026 set costprice = 1.2469 * 20 where itemno = 502798
select * from stockcount2026 where itemno = 502798
