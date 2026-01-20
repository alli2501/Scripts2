select * from sgvariants where [status] = 18
update sgvariants set [Status] = 1 where [Status] = 18

update sgvariants set [Status] = 18 where createdat >= '11.13.2025'

update sgvariants set variantid = (select top 1 id from sfvariants where sku = sgvariants.sku)

select count(*) from inventory
select max([Date]) from inventory
select count(*) from inventory where shop = 1001 and Quantity > 0

update inventory set Quantity = 0 where shop = 1001

select * from variants where StockItem > 0

select * from stockcounts where variantcode = '500000-001' order by [Date] desc

select count(distinct variantcode)
from Purchases
	where [Date] >= '11.01.2024'
	and shop = 1001

-- Insert new variants into Inventory table from Purchases
-- Shop 1001
insert into Inventory (ItemNo, VariantCode, Shop, Quantity, [Date])
select distinct ItemNo, trim(VariantCode), Shop, 0, '1.1.2025'
from Purchases
where [Date] >= '11.20.2025'
and Shop = 1001
and not exists (
	select 1
	from Inventory
	where VariantCode = Purchases.VariantCode
	and Shop = Purchases.Shop
)
group by ItemNo, VariantCode, Shop

-- Shop 1000
insert into Inventory (ItemNo, VariantCode, Shop, Quantity, [Date])
select distinct ItemNo, trim(VariantCode), Shop, 0, '1.1.2025'
from Purchases
where [Date] >= '12.20.2025'
and Shop = 1000
and not exists (
	select 1
	from Inventory
	where VariantCode = Purchases.VariantCode
	and Shop = Purchases.Shop
)
group by ItemNo, VariantCode, Shop

select count(*) from inventory where shop = 1001 and quantity < 0
update inventory set quantity = 0 where shop = 1001 and quantity < 0
-- Update Inventory table quantity from Purchases
-- Shop 1001
update inventory
set Quantity += (
	select isnull(sum(Quantity), 0)
	from Purchases
	where [Date] >= '12.20.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Inventory.Shop
)
where Shop = 1001

select * from inventory where UnitPrice is null

-- Shop 1000
update inventory
set Quantity += (
	select isnull(sum(Quantity), 0)
	from Purchases
	where [Date] >= '12.20.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Inventory.Shop
)
where Shop = 1000

select sum(quantity) from purchases where VariantCode = '501143-002' and [Date] >= '1.1.2025' and shop = 1000
select sum(quantity) from SalesDetails where VariantCode = '501143-002' and [Date] >= '1.1.2025' and shop = 1000
select * from inventory where VariantCode = '501143-002'
select * from purchases where VariantCode = '501143-002' and [Date] >= '1.1.2025' and shop = 1000
-- Update Inventory table quantity from Sales
-- Shop 1001

update inventory
set Quantity -= (
	select isnull(sum(Quantity), 0)
	from SalesDetails
	where [Date] >= '01.14.2026'
	and VariantCode = inventory.VariantCode
	and Shop = Convert(nvarchar(255), Inventory.Shop)
)

select * from purchases where [Date] = '12.15.2025'
select * from inventory where variantcode = '524095-002'

update inventory
set Quantity -= (
	select isnull(sum(Quantity), 0)
	from SalesDetails
	where [Date] >= '01.13.2026'
	and VariantCode = inventory.VariantCode
	and Shop = '1005'
)
where shop = 1000

select max([Date]) from inventory

update inventory
set [Date] = (
	select isnull(max([Date]), inventory.[Date])
	from SalesDetails
	where [Date] >= '12.31.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Convert(nvarchar(255), Inventory.Shop)
)

select * from sgvariants where itemno = 516364
-- Shop 1001
update inventory
set Quantity -= (
	select isnull(sum(Quantity), 0)
	from SalesDetails
	where [Date] >= '11.27.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Convert(nvarchar(255), Inventory.Shop)
)
where Shop = 1000

-- Update Inventorytable - Barcode
Update Inventory
set Barcode = (select top 1 barcode from Prices where VariantCode = Inventory.VariantCode order by StartDate desc)
where Barcode is null

-- Update Inventorytable - Barcode
Update Inventory
set Barcode = (select top 1 barcode from Prices where VariantCode = Inventory.VariantCode order by StartDate desc)

-- Update Inventorytable - CostPrice
Update Inventory
set CostPrice = (select top 1 UnitPrice from Prices where VariantCode = Inventory.VariantCode and SalesCode = 'SGI-EX' order by StartDate desc)
where CostPrice is null

Update Inventory
set CostPrice = (select top 1 UnitPrice from Prices where ItemNo = Inventory.ItemNo and SalesCode = 'SGI-EX' order by StartDate desc)
where CostPrice is null

-- Update Inventorytable - UnitPrice
Update Inventory
set UnitPrice = (select top 1 UnitPrice from Prices where VariantCode = Inventory.VariantCode and SalesCode = 'ISLAND' order by StartDate desc)
where UnitPrice is null

-- Update Inventorytable - ColliId
Update Inventory
set ColliId = (select top 1 CollliId from Colli where Variant = Inventory.VariantCode)

update Inventory
set [Date] = (select isnull(max([Date]), '01.01.2025') from SalesDetails
	where [Date] >= '01.01.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Convert(nvarchar(255), Inventory.Shop))

select top 1 CollliId from Colli where VariantCode = '500000-001'

	select isnull(sum(Quantity), 0)
	from SalesDetails
	where [Date] >= '11.01.2024'
	and VariantCode = '500098-001'
	and Shop = '1001'

	select isnull(sum(Quantity), 0)
	from Purchases
	where [Date] >= '11.01.2024'
	and VariantCode = '500098-001'
	and Shop = '1001'

	select * from inventory where variantcode = '500000-001'

	select * from inventory where not ColliId is Null
	update Inventory 
	set CostPrice = (select top 1 

	select sum(Quantity * CostPrice)
	from Inventory
	where Quantity >= 0 and not CostPrice is null

select shop, sum(quantity)
from Inventory
where ItemNo = 511891
group by shop

select * from Inventory
where ItemNo = 521836
and shop = 1000
511891-124     
511891-123
511891-121

update Inventory set VariantCode = Trim(VariantCode)
select * from inventory where variantcode = '524307-001'

select * from variants where itemno = 500098 order by code
select distinct variantcode from inventory where itemno = 511891

select shop, count(*) from inventory where [Date] >= '11.15.2025' group by shop

select * from inventory where itemno = 501143 and shop = 1000

exec itemno_variants_story '511891'
select * from purchases where [Date] = '12.01.2025' and itemno = 501143

update inventory
set Quantity += (
	select isnull(sum(Quantity), 0)
	from Stockcounts
	where [Date] >= '01.01.2025'
	and VariantCode = inventory.VariantCode
	and Shop = Inventory.Shop
)
where Shop = 1000

select i.VariantCode, i.Shop, i.Quantity, i.[Date], sum(s.quantity) AS [Quantity 2024]
from Inventory i
left outer join SalesDetails s on s.VariantCode = i.VariantCode and s.Shop = i.Shop and s.[Date] >= '11.28.2024' and s.[Date] <= '12.24.2024'
where i.ItemNo = 501143 
and i.Shop = 1000 
group by i.VariantCode, i.Shop, i.Quantity, i.[Date]
order by i.VariantCode desc

select * from stockcounts where variantcode = '501143-020' and [Date] >= '1.1.2025'

select i.ItemNo, i.[Description], p.* 
from items i
join Purchases p on i.ItemNo = p.ItemNo and p.[Date] >= '1.1.2025'
where i.ItemNo = 513001 and [Category] = 'FOOD'
order by p.[Date] desc

alter table inventory
add PickList bit


select * from picklist

update inventory
set picklist = 1 where variantcode in (select sku from picklist)

select * from inventory
where VariantCode in (
select VariantCode from inventory where picklist > 0 and shop = 1000 and quantity < 10)
and shop = 1001

select count(*) from picklist
519047-002