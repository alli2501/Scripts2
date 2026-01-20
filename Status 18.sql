update sgvariants set [Status] = 1 where [Status] = 18 and CreatedAt >= '12.11.2025'

update sgvariants set [Status] = 18 where CreatedAt >= '12.18.2025'

update SGVariants
set InvKR = (select Quantity from Inventory where VariantCode = SKU and shop = 1001)
where [Status] = 18

update SGVariants set VariantId = (select ID from SFVariants where SKU = SGVariants.SKU)
where [Status] = 18

update SGVariants
set InvTotal = InvSL + InvKR
where [Status] = 18

select * from SGVariants where [Status] = 18
update SGVariants set [Status] = 1 where [Status] = 18 and CreatedAt < '12.11.2025'

select i.[Category], i.[Group], i.SubGroup, sum(grosssales) as sales
from salesdetails s, items i
where [Date] >= '11.01.2025'
and shop = 1000
--and i.SubGroup = 'GIFT BAGS'
and s.itemno = i.ItemNo
group by i.[Category], i.[Group], i.SubGroup
order by sum(grosssales) desc

select i.[Category], i.[Group], i.SubGroup, sum(grosssales) as sales
from salesdetails s, items i
where [Date] >= '11.01.2023' and [Date] <= '12.12.2023'
and shop = 1000
--and i.SubGroup = 'GIFT BAGS'
and s.itemno = i.ItemNo
group by i.[Category], i.[Group], i.SubGroup
order by sum(grosssales) desc

select sum(grosssales)
from salesdetails s, items i
where [Date] >= '11.01.2023' and [Date] <= '12.14.2023'
and shop = 1000
and i.SubGroup = 'GIFT BAGS'
and s.itemno = i.ItemNo

select sum(grosssales)
from salesdetails s, items i
where [Date] >= '12.15.2024' and [Date] <= '12.31.2024'
and shop = 1000
and i.SubGroup = 'GIFT BAGS'
and s.itemno = i.ItemNo

select shop, sum(quantity * UnitPrice)
from Inventory s, items i
--and shop = 1000
where i.SubGroup = 'GIFT BAGS'
and s.itemno = i.ItemNo
group by shop

select shop, sum(quantity) from inventory
where itemno = 502912
group by shop

select variantcode, sum(quantity)
from inventory
where itemno = 502911
group by variantcode
order by sum(quantity) desc

select shop, sum(grosssales) from salesdetails where [Date] >= '1.1.2025' group by shop

select * from purchases where variantcode = '519086-004'

select * from salesdetails where variantcode = '519086-004'
select * from inventory where variantcode =  '519086-002'

select shop, i.[Category], sum(quantity * costprice)
from Inventory inv, Items i
where i.ItemNo = inv.ItemNo
group by shop, i.[Category]
order by i.[Category], shop