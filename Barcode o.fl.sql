exec Item_Inventory 507235
select * from Purchases where ItemNo = 507870
select * from Variants where ItemNo = 507235
select * from items where SGWebshopId = 'd2d18897'

update Variants
set Barcode = ''

select * from Items where ItemNo = 510089
select MAX([Date]) from Invoices

select * from variants

update Variants
set Barcode = (select substring(Barcode, 2, 12) from Variants v where v.Code = variants.Code and TRIM(v.Barcode) > ''),
    costprice = (select costprice from Variants v where v.Code = variants.Code and TRIM(v.Barcode) > '')
where Code in (
select code
from Variants
where ItemNo = 507235
group by Code
having COUNT(*) > 1)
and TRIM(barcode) = ''

delete from Variants
where Code in (
select code
from Variants
where ItemNo = 507235
group by Code
having COUNT(*) > 1)
and ShopifyId is null

update Variants
set Barcode = '5' + Barcode
where ItemNo = 507235
and LEN(Barcode) < 13


update Variants set Barcode = '' where Id = '67ed2082-75ad-4d34-bf2d-72b126a8553e'
update Variants set Barcode = '' where Id = '93691187-4a6c-41b6-987f-62fe3fae04f5'
