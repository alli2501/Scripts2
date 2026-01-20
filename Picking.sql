/****** Script for SelectTopNRows command from SSMS  ******/
SELECT TOP (1000) [id]
      ,[order_no_from]
      ,[order_no_to]
      ,[active]
      ,[productCount]
      ,[Version]
      ,[CreatedAt]
      ,[UpdatedAt]
      ,[Deleted]
  FROM [dbo].[PickingLists] order by CreatedAt

  select [Category], COUNT(*) from PickingListItems where pickinglist_id = '62E62DC2-5DC3-4751-825D-D46E2719535F'
  group by [Category]

  select count(*) from PickingListItems where pickinglist_id = '63010FD1-F86E-4F3C-871F-15658E764D90'

  delete from PickingListItems where pickinglist_id = '00B87F8A-0E16-45F2-A32C-4ECB634360C7'
  delete from PickingLists where id = '00B87F8A-0E16-45F2-A32C-4ECB634360C7'

  select * from PickingListItems where pickinglist_id = 'B519B9CC-4673-49EF-A074-950C58849260'
  select * from PickingListItems where pickinglist_id = '8A09BF3C-004D-44DE-8AD2-EB1E0D57F5B2'
  select * from PickingLists where id = 'FA5752B9-6044-40AA-BC2D-C3A9D74BDBF7'

  update PickingListItems set [Status] = 'unknown' where pickinglist_id = '68375015-2C8F-462A-A5BE-61D44BE43148'
  update PickingListItems set [Status] = 'unknown' where pickinglist_id = '68375015-2C8F-462A-A5BE-61D44BE43148'

  update PickingListItems set Created = GETDATE() where pickinglist_id = '8A09BF3C-004D-44DE-8AD2-EB1E0D57F5B2'
  update PickingListItems set Shelf = '' where pickinglist_id = '1494F065-74D2-48A2-818C-6C61179F95A1'

  update PickingListItems set ItemNo=RTRIM(ItemNo), id = rtrim(id), FullfillmentStatus='', Shelf = '', Created = CreatedAt where pickinglist_id = '45EF7C68-B57C-4911-ACAA-D0105061BAAF'

  update PickingListItems set ImageUrl=RTRIM(ImageUrl), id = rtrim(id), FullfillmentStatus='', Shelf = '', Created = CreatedAt where pickinglist_id = '45EF7C68-B57C-4911-ACAA-D0105061BAAF'
  update PickingListItems set [Status] = RTRIM([Status]) where pickinglist_id='45EF7C68-B57C-4911-ACAA-D0105061BAAF'
  update PickingLists set id = RTRIM(id) where id = '91899D71-976A-404C-B839-4C0CFBCA89BB'

  select * from stockcounts where year([Date]) = 2019
  select * from items where itemno = 507374

  select * from PickingListItems where ItemNo = '505904'

  select i.[Description], s.* 
  from salesdetails s, Items i
  where [Date] >= '11.1.2021' and grosssales/quantity = 362 and quantity > 0
  and i.ItemNo = s.itemno

  select s.itemno, i.[Description], sum(quantity) 
  from salesdetails s, Items i 
  where [Date] >= '12.1.2020' and [Date] <= '12.31.2020' and i.ItemNo = s.itemno
  group by s.itemno, i.[Description] order by sum(quantity) desc
