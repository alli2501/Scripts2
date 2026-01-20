select * from banki2 where dags='12.31.2012' order by dags

select sum(upphaed) from hreyfingar where year(dags)=2013 and lykill = '7811'
 and lykill = '7811' order by dags

select max(dags) from banki

select count(*) from banki2 where year(dags)=2014
select count(*) from banki where year(dags)=2014
select * from banki2 where year(dags) = 2014 and (dags='06.24.2014' or sedilnumer='0050614' or sedilnumer='0030614') and tilvisun='5810051050'
select * from banki2 where dags='06.06.2014'
select count(*) from snidmat

select sum(upphaed) from banki2 where year(dags)=2014 and lykill='7850'
select * from banki2 where year(dags)=2014 and lykill='7850' order by dags
select * from banki2 where year(dags)=2014 and tilvisun='5810051050' and texti = 'Seðlar' and faerslulykill='01' order by dags
select sum(upphaed) from banki2 where year(dags)=2014 and tilvisun='5810051050' and texti = 'Seðlar' and faerslulykill='01' and lykill='7811'
select sum(upphaed) from banki2 where year(dags)=2014 and lykill='7811' and dags <= '05.31.2014'

delete from snidmat
insert into snidmat values('23812',null,'02',null,null,'8700','Skuldabréf 3',null)
insert into snidmat values('395581017',null,'02',null,null,'8710','Skuldabréf 1',null)
insert into snidmat values('395581018',null,'02',null,null,'8720','Skuldabréf 2',null)
insert into snidmat values('5810051050',null,'02','17',null,'8730','Skuldabréf Halakot',null)
insert into snidmat values('MG5810051050',null,'02',null,null,'9410','Launagreiðsla',null)
insert into snidmat values(null,null,null,'51',null,'9322','Símgreiðsla',null)
insert into snidmat values('5810051050','Seðlar','01',null,null,'7850','Dagsuppgjör',null)
insert into snidmat values('581001050','Seðlar','01',null,null,'7850','Dagsuppgjör',null)
insert into snidmat values('Kringlan','Seðlar','01',null,null,'7850','Dagsuppgjör',null)
insert into snidmat values('KR','Seðlar','01',null,null,'7850','Dagsuppgjör',null)
insert into snidmat values('Smáralind','Seðlar','01',null,null,'7850','Dagsuppgjör',null)
insert into snidmat values('4406861259',null,null,null,null,'XXXX','Borgun hf.',null)
insert into snidmat values('4404140520',null,null,null,null,'4150','Glersýn',null)
insert into snidmat values('5312050810',null,null,null,null,'4410','Nova ehf.',null)
insert into snidmat values('vmatar',null,null,null,null,'3340','Matur',null)
insert into snidmat values('matur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('V/Matur',null,null,null,null,'3340','Matur',null)
--insert into snidmat values('V/matur',null,null,null,null,'XXXX','Matur',null)
insert into snidmat values('v.matur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v. matur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v. asktur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v mat',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v. mismun',null,null,null,null,'3340','Mismunur',null)
insert into snidmat values('V/verlsun',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('v/matar',null,null,null,null,'3340','Matur',null)
insert into snidmat values('00matur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('Kaffist',null,null,null,null,'3340','Matur',null)
insert into snidmat values('matur stm',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v/martur',null,null,null,null,'3340','Matur',null)
insert into snidmat values('v/versl',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('v/verslu',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('V/Högni',null,null,null,null,'4150','Ljós',null)
insert into snidmat values('v/ljós',null,null,null,null,'4150','Ljós',null)
insert into snidmat values('5810051050',null,null,null,null,'3340','Matur','Matur')
--insert into snidmat values('5810051050',null,null,null,null,'XXXX','Matur','v/matur')
insert into snidmat values('5810051050',null,null,null,null,'4460','Verslun','Verslun')
insert into snidmat values('5810051050',null,null,null,null,'4460','Verslun','v/versl')
insert into snidmat values('5810051050',null,null,null,null,'4315','Akstur','Akstur')
insert into snidmat values(null,null,null,null,null,'3340','Matur','00matur')
insert into snidmat values('versl',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('Verslun',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('V/verslun',null,null,null,null,'4460','Verslun',null)
insert into snidmat values('5810051050','Millifært','01','03',null,'XXXX','Millifærsla milli reikninga',null)
insert into snidmat values('Borgun hf.',null,null,null,null,'9412','Borgun hf.',null)
insert into snidmat values('6710101670',null,null,null,null,'XXXX','Fjölmennt, símenntunar- og ses',null)
insert into snidmat values('4502932379',null,null,null,null,'XXXX','Foreldrafélag Vesturbæjarskóla',null)
insert into snidmat values('6501694849',null,null,null,null,'XXXX','Hveragerðisbær',null)

insert into snidmat values('6306061950',null,'01','03',null,'XXXX','Hvalfjarðarsveit',null)
insert into snidmat values('4911770129',null,'01','03',null,'XXXX','Hrafnista,dvalarheim aldraðra',null)
insert into snidmat values('640394447900',null,'01','01',null,'XXXX','Landspítalasjóður',null)
insert into snidmat values('7103090780',null,'02','03',null,'XXXX','Fasteignasala Lögmanna Suðu eh',null)
insert into snidmat values('6505982029',null,'01','03',null,'XXXX','Sveitarfélagið Árborg',null)

insert into snidmat values('5604992139',null,null,null,null,'XXXX','Slysavarnafélagið Landsbjörg',null)
insert into snidmat values('580599311900',null,null,null,null,'XXXX','Verslunin Útilíf',null)
insert into snidmat values('5106942289',null,null,null,null,'XXXX','Borgarbyggð',null)
insert into snidmat values('6305140610',null,null,null,null,'XXXX','Skátamót ehf.',null)
insert into snidmat values('4201693889',null,null,null,null,'XXXX','Alþingi',null)
insert into snidmat values('2704864449',null,null,null,null,'XXXX','Guðrún Freyja Daðadóttir',null)
insert into snidmat values('4409962649',null,null,null,null,'3340','Kaffitár ehf.',null)
insert into snidmat values('630269075900',null,null,null,null,'XXXX','Ás styrktarfélag',null)
insert into snidmat values('4509780199',null,null,null,null,'XXXX','SÁÁ styrktarsjóður',null)
insert into snidmat values('5002892529',null,null,null,null,'XXXX','SOS-barnaþorpin',null)
insert into snidmat values('6509091270',null,null,null,null,'XXXX','Sjóvá-Almennar tryggingar hf.',null)
insert into snidmat values('5201696019',null,null,null,null,'XXXX','Hjúkrunarheimilið Fellsendi',null)
insert into snidmat values('6002694539',null,null,null,null,'XXXX','Skógræktarfélag Reykjavíkur',null)
insert into snidmat values('6112111630',null,null,null,null,'4315','Dekurflutningar ehf.',null)
insert into snidmat values('6010820209',null,null,null,null,'XXXX','Logoflex ehf',null)
insert into snidmat values('4803120740',null,null,null,null,'XXXX','POP People ehf.',null)
insert into snidmat values('6812121830',null,null,null,null,'XXXX','Lagnaþjónustan ehf.',null)
insert into snidmat values('5502690239',null,null,null,null,'XXXX','Háskólinn á Bifröst ses.',null)
insert into snidmat values('6303120780',null,null,null,null,'XXXX','Bragðgott ehf.',null)
insert into snidmat values(null,null,null,'93',null,'XXXX','Þjónustugjald',null)
insert into snidmat values(null,null,null,'15',null,'XXXX','Innvextir',null)
insert into snidmat values(null,null,null,'SK',null,'XXXX','Fjármagnstekjuskattur',null)
insert into snidmat values('8700003002',null,null,'54',null,'XXXX','Innborgun kreditkort',null)
insert into snidmat values('0883901620',null,null,'54',null,'XXXX','Virðisaukaskattur',null)
insert into snidmat values('5810051050','Gjafabréf',null,null,null,'3380','Gjafabréf',null)
insert into snidmat values(null, null,null,null,'580991-1069','9412','Allianz Ísland hf. söluumboð',null)
insert into snidmat values('POSTKRAFA',null,null,'03',null,'XXXX','Póstkrafa',null)
insert into snidmat values('Akstur',null,null,'07',null,'4315','Akstur',null)
insert into snidmat values('5108982579',null,null,'07',null,'4315','Akstur',null)
insert into snidmat values('540269645900',null,'01','01',null,'XXXX','Ríkissjóður sölureikn',null)
insert into snidmat values('540269645900',null,'01','01',null,'XXXX','Ríkissjóður sölureikn',null)
insert into snidmat values(null, 'Innborgun á reikning', '01', 'UB', null, '7830', 'Debetkort', '0035786')
insert into snidmat values('5810051050', 'Millifært', '02', '03', null, 'XXX', 'Millifærslur milli reikninga', null)
insert into snidmat values(null, 'Vaxtanóta', '02', '11', null, 'XXX', 'Vaxtanóta', null)
insert into snidmat values(null, 'ELECTRON þjónustugjald', '02', 'UL', null, 'XXX', 'Vaxtanóta', '0035786')
insert into snidmat values(null, 'Bankalína', '02', 'BL', null, 'XXX', 'Bankalína', null)
insert into snidmat values(null, 'Breytingargjald', '02', 'SI', null, 'XXX', 'Breytingargjald', 'SI')
insert into snidmat values(null, 'Þóknun', '02', '26', null, 'XXX', 'Þóknun', null)

Innborgun á reikning
select * from snidmat where sedilnumer = '0035786'
select * from banki where texti = 'Innborgun á reikning' and textalykill='UB' and faerslulykill='01' and sedilnumer='0035786' and year(dags)=2014


insert into snidmat 
select substring(kennitala,1,6) + substring(kennitala,8,4), null, null, null, null, lykill, nafn,null from adilar
where 0 = 
(select count(*) from snidmat
where tilvisun = substring(kennitala,1,6) + substring(kennitala,8,4))

select * from countries
select * from shops where country='Netherlands' order by id

delete from shops where name = 'Oasen'
update shops set name = 'Oasen' where id = 1050
delete from vidskiptadagar where fk_shop > 1001 and fk_shop < 2000 and fk_shop != 1050
delete from sala where fk_shop > 1001 and fk_shop < 2000 and fk_shop != 1050


insert into shops (id,name,country,[address],email,col,[index]) values (1050,'Ålesund Storsenter','Norway',null,null,5,1)
insert into shops (id,name,country,[address],email,col,[index]) values (1059,'Ålesund Storsenter','Norway',null,null,5,1)
insert into shops (id,name,country,[address],email,col,[index]) values (1061,'Markveien','Norway',null,null,5,1)
insert into shops (id,name,country,[address],email,col,[index]) values (1065,'Steinkjer','Norway',null,null,5,1)

insert into shops (id,name,country,[address],email,col,[index]) values (3001,'Zwolle','Netherlands',null,null,3,2)
insert into shops (id,name,country,[address],email,col,[index]) values (3002,'Amsterdam - Nieuwendijk','Netherlands',null,null,3,3)
insert into shops (id,name,country,[address],email,col,[index]) values (3003,'Den Haag','Netherlands',null,null,3,4)

insert into shops (id,name,country,[address],email,col,[index]) values (6005,'Xannadu','Spain',null,null,6,5)
insert into shops (id,name,country,[address],email,col,[index]) values (4002,'La defense','France',null,null,3,3)
set identity_insert shops on

select * from banki2 where tilvisun='4404140520'
select * from adilar where nafn like 'Glersýn%'

select s.*, v.heiti 
from sala s, voruflokkar v
where fk_shop=3000 and fk_dagsetning='07.05.2014'
and v.id = s.fk_voruflokkur

delete from sala where fk_shop=3002 and fk_dagsetning < '11.06.2015'
delete from vidskiptadagar where fk_shop=3002 and dagsetning < '11.06.2015'

delete from vidskiptadagar where fk_shop > 1001 and fk_shop < 2000 and dagsetning >= '02.04.2016'

select * from shops where id=1051
select * from banki2 where upphaed < 0 and year(dags) = 2015 and month(Dags) >= 11
order by dags

select * from banki2 where id = '59361X298'
exec sales_country_month 364,'Norway',2016,2

select * from adilar where kennitala='450290-2549'
select * from adilar where kennitala='690310-0900'
select * from snidmat where tilvisun = '6903100900'
select * from snidmat where heiti = 'Almenni lífeyrissjóðurinn'
update snidmat set tilvisun = '4502902549' where heiti = 'Almenni lífeyrissjóðurinn'

delete from snidmat
delete from snidmat where tilvisun = '4502902549'

update snidmat set lykill='8710' where tilvisun = '395581017'
update snidmat set lykill='8720' where tilvisun = '395581018'
update snidmat set lykill='8700' where tilvisun = '23812'
update snidmat set lykill='9410' where tilvisun = 'MG5810051050'
update snidmat set lykill='9322' where textalykill = '51'

select count(*) from banki2 where year(dags) = 2014 and tilvisun = '23812' order by dags
delete from snidmat
select * from banki2 where year(dags)=2014 and textalykill='39'

update banki2 
set lykill = (
select distinct(lykill) from snidmat s
where ((s.Tilvisun is null) or (banki2.Tilvisun = s.Tilvisun))
and ((s.Texti is null) or (banki2.Texti = s.Texti))
and ((s.Faerslulykill is null) or (banki2.Faerslulykill = s.Faerslulykill))
and ((s.Textalykill is null) or (banki2.Textalykill = s.Textalykill))
and ((s.Kennitala is null) or (banki2.Kennitala = s.Kennitala))
and ((s.Sedilnumer is null) or (banki2.Sedilnumer = s.Sedilnumer))
)
where year(dags) = 2014
and (lykill is null)

select * from banki where year(dags)=2015

select * from sendingar where year(dags) = 2014


select * from banki2
where year(dags) = 2014
and id not in (
select b.id 
from banki2 b, Snidmat s
where year(dags) = 2014
and ((s.Tilvisun is null) or (b.Tilvisun = s.Tilvisun))
and ((s.Texti is null) or (b.Texti = s.Texti))
and ((s.Faerslulykill is null) or (b.Faerslulykill = s.Faerslulykill))
and ((s.Textalykill is null) or (b.Textalykill = s.Textalykill))
and ((s.Kennitala is null) or (b.Kennitala = s.Kennitala))
and ((s.Sedilnumer is null) or (b.Sedilnumer = s.Sedilnumer))
)
and not ((faerslulykill = '02' and textalykill = '03') or textalykill = '44')
--and texti != 'VISA'
and bunkanumer not like 'BF%'
order by dags

select * from banki where year(dags)=2014 and textalykill='36'

and faerslulykill = '02' and tilvisun = '5810051050' and skyring = 'Kiosk ehf'

select * from lyklar where heiti = 'Sjóður'
select * from hreyfingar where lykill = '7850'

select sum(upphaed) from banki2 where year(dags)=2014 and bunkanumer like 'BF%'

select * from banki2 where year(dags)=2014 and faerslulykill = '02' and tilvisun = '5810051050' and skyring = 'Kiosk ehf'

select * from banki2 where bunkanumer='TB41'

select * from banki2 where tilvisun = '8700003002'

select * from banki2 where dags >= '08.05.2014' and dags <= '08.10.2014'

exec sales_country_month 364,'Denmark',2016,1
exec sales_weeks 2016,1000,1001,0,0
select * from events
insert into 
select * from sala where fk_dagsetning='01.28.2015' and fk_shop=9581

update sala set sala = sala/100 where fk_dagsetning='01.28.2015' and fk_shop=9581



delete from vidskiptadagar where viðskiptavinir <= 5
and viðskiptavinir > 1

select * from vidskiptadagar where fk_shop=9575 and year(dagsetning)=2015 and month(dagsetning) = 2

select * from banki2 where id='591547522'

select * from snidmat where kennitala = '220563-4139'

delete from snidmat where kennitala = '220563-4139'

select * from voruflokkar
select sum(sala) from sala where fk_shop = 1001 and fk_voruflokkur=24 and fk_dagsetning > '10.01.2015'

select s1.heiti, b1.* from banki2 b1, snidmat s1
where id in (
select id from
(
select b.* 
from banki2 b, Snidmat s
where year(dags) = 2014
and ((s.Tilvisun is null) or (b.Tilvisun = s.Tilvisun))
and ((s.Texti is null) or (b.Texti = s.Texti))
and ((s.Faerslulykill is null) or (b.Faerslulykill = s.Faerslulykill))
and ((s.Textalykill is null) or (b.Textalykill = s.Textalykill))
and ((s.Kennitala is null) or (b.Kennitala = s.Kennitala))
and ((s.Sedilnumer is null) or (b.Sedilnumer = s.Sedilnumer))
--order by heiti,dags
) as a
group by id
having count(*) > 1
)
and ((s1.Tilvisun is null) or (b1.Tilvisun = s1.Tilvisun))
and ((s1.Texti is null) or (b1.Texti = s1.Texti))
and ((s1.Faerslulykill is null) or (b1.Faerslulykill = s1.Faerslulykill))
and ((s1.Textalykill is null) or (b1.Textalykill = s1.Textalykill))
and ((s1.Kennitala is null) or (b1.Kennitala = s1.Kennitala))
and ((s1.Sedilnumer is null) or (b1.Sedilnumer = s1.Sedilnumer))
order by tilvisun,heiti

select substring(kennitala,1,6) + substring(kennitala,8,4),lykill from adilar 


select * from snidmat where tilvisun='2205634139'
select * from lyklar where lykill='9412'


select * from lyklar where heiti like '%erl%'
select * from heatmap

select Left(Convert(varchar,[Date],120),10)+ ',' + 
       Convert(varchar(2),(DatePart(hh,[Time]) - 10) * 4 + Round(DatePart(mi,[Time]) / 15, 0) * 1, 2) + ',' + 
	    --Convert(varchar(2),Replace(STR(Round(DatePart(mi,[Time]) / 15, 0) * 1, 2), Space(1), '0')) + ',' + 
	   convert(varchar,amount) from heatmap
order by [Date],[Time]
select min(time) from heatmap

select * from vidskiptadagar where fk_shop=9574 and dagsetning >= '02.01.2016' and dagsetning <= '02.11.2016'

create table Heatmap (
fk_shop int,
[Date] DateTime,
[Time] DateTime,
Amount Decimal)

create table Snidmat (
Tilvisun varchar(100),
Texti varchar(255),
Faerslulykill varchar(2),
Textalykill varchar(2),
Kennitala varchar(11),
Lykill varchar(4))

alter table Snidmat
add Sedilnumer varchar(100)
select * from shops where id = 9576

select max([Date]) from Heatmap where fk_shop=9553
ALTER TABLE Heatmap
ADD PRIMARY KEY (fk_shop, [Date], [Time])

delete from heatmap
where (convert(varchar,fk_shop) + convert(varchar, [Date]) + convert(varchar,[Time])) in
(
select convert(varchar,fk_shop) + convert(varchar, [Date]) + convert(varchar,[Time])
from heatmap
group by fk_shop,[Date],[Time]
having count(*) > 1) as b

DELETE FROM heatmap WHERE fk_shop not IN (SELECT empno FROM (SELECT empno, ROW_NUMBER() OVER (PARTITION BY empno ORDER BY empno) 
AS [ItemNumber] FROM heatmap) a WHERE ItemNumber > 1)
or empname not in
(select empname from (select empname,row_number() over(PARTITION BY empno ORDER BY empno) 
AS [ItemNumber] FROM heatmap) a WHERE ItemNumber > 1)

order by fk_shop, [Date], [Time]

alter table heatmap
alter column [Time] datetime not null


alter table shops add Heatmap_max decimal
update shops set Heatmap_max = 4000 where id=9574
update shops set Heatmap_max = 9000 where id=9553
update shops set Heatmap_max = 6000 where id=9575

select tilvisun,count(*) from banki2 where year(dags) = 2014
group by tilvisun

select a.kennitala,a.nafn,count(*)
from adilar a, banki2 b
where b.kennitala = a.kennitala
and year(b.dags) = 2014
group by a.kennitala, a.nafn

select kennitala,count(*)
from banki2
where
year(dags) = 2014 
and kennitala not in (select kennitala from adilar)
group by kennitala




select * from hreyfingar where year(dags)=2013
