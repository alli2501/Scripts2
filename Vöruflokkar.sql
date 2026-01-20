select i.itemno, inv.VariantCode, i.[Description], inv.[Date], inv.UnitPrice, inv.Barcode, sfv.ImageUrl, sum(inv.Quantity * inv.CostPrice) as [Value], sum(inv.Quantity) as Quantity
from inventory inv
join items i on i.itemno = inv.itemno and i.SubGroup = 'EXTRUDED'
left outer join SFVariants sfv on sfv.SKU = inv.VariantCode
where inv.shop = 1000
group by i.itemno, inv.VariantCode, i.[Description], sfv.ImageUrl, inv.[Date], inv.UnitPrice, inv.Barcode
order by [Value] desc

select max(fk_dagsetning) from sala where fk_shop = 1005

select sum(sala) from sala where fk_shop = 1005 and fk_dagsetning = '10.29.2025'

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'RIBBONS'
where [Date] >= '11.01.2025'
group by shop

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'RIBBONS'
where [Date] >= '11.01.2024' and [Date] <= '12.31.2024'
and ISNUMERIC(s.ItemNo) > 0
group by shop

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'RIBBONS'
where [Date] >= '11.01.2023' and [Date] <= '12.31.2023'
and ISNUMERIC(s.ItemNo) > 0
group by shop

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'WRAPPING A' and SubGroup = 'GIFT BAGS'
where [Date] >= '11.01.2025'
group by shop

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'WRAPPING A' and SubGroup = 'GIFT BAGS'
where [Date] >= '11.01.2024' and [Date] <= '12.31.2024'
and ISNUMERIC(s.ItemNo) > 0
group by shop

select shop, sum(GrossSales)
from SalesDetails s
join Items i on i.ItemNo = s.ItemNo and i.[Group] = 'WRAPPING A' and SubGroup = 'GIFT BAGS'
where [Date] >= '11.01.2023' and [Date] <= '12.31.2023'
and ISNUMERIC(s.ItemNo) > 0
group by shop

