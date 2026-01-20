
select country, shop, currency, fk_voruflokkur,
sum(sala) as sala from
(
select c.name as country, s.name as shop, c.currency, 
                            CASE 
	                        WHEN a.fk_voruflokkur = 3 THEN 'FOOD' 
	                        ELSE 'MISC'
                        END as fk_voruflokkur,
sum(a.sala) as sala
from countries c, shops s, sala a
where month(a.fk_dagsetning) = 2
and s.id = a.fk_shop
and c.name = s.country
group by c.name, s.name, fk_voruflokkur, c.currency
) as tafla
group by country, shop, fk_voruflokkur, currency

delete from vidskiptadagar where fk_shop=9575 and dagsetning = '02.05.2015'

update shops set name = 'Dun Laoghaire' where country = 'Ireland'

select * from shops where country = 'Spain'
select * from countries
update countries set countrycode = 81 where name = 'Japan'

select sum(sala) from sala where fk_shop=1029 and fk_dagsetning >= '02.01.2016' and fk_dagsetning <= '02.09.2016'
select sum(sala) from sala where fk_shop=9581 and fk_dagsetning >= '12.01.2014' and fk_dagsetning <= '12.31.2014'
select fk_dagsetning,sum(sala) from sala 
where fk_shop=9581 and fk_dagsetning >= '12.01.2014' and fk_dagsetning <= '12.31.2014'
group by fk_dagsetning

select * from sala where fk_shop=9575 and fk_dagsetning = '02.05.2015'

exec sales_country_month 364, 'France', 2015, 12

DECLARE @start_date DATETIME;
DECLARE @end_date DATETIME;
DECLARE @year INT;
DECLARE @month INT;
DECLARE @shop INT;
DECLARE @shop2 INT;
DECLARE @daysToSubtract INT;
Set @year = 2015;
Set @month = 12;
Set @start_date = CONVERT(datetime, CONVERT(char(4), @year) + CONVERT(char(2), @month) + '01');
Set @end_date = DATEADD(d, -1, DATEADD(m, DATEDIFF(m, 0, @start_date) + 1, 0));
Set @shop = 4000;
Set @shop2 = 4000;
Set @daysToSubtract = 364;
WITH    AllDays
          AS ( SELECT   @start_date AS [Date]
               UNION ALL
               SELECT   DATEADD(DAY, 1, [Date])
               FROM     AllDays
               WHERE    [Date] < @end_date )
	SELECT [Date] as Dagsetning, Countries.Currency, ISNULL(vskd1.Viğskiptavinir,0) as Viğskiptavinir, ISNULL(SUM(Sala_1.Sala),0) AS Sala,
						  (SELECT ISNULL(SUM(Sala),0) AS Expr1
						   FROM      Sala
						   WHERE   (fk_dagsetning = [Date] - 364) AND (fk_shop = @shop)) AS salaifyrra,
						  ISNULL((SELECT Viğskiptavinir
						   FROM      Vidskiptadagar AS vskd2
						   WHERE   (Dagsetning = [Date] - @daysToSubtract) AND (fk_shop = @shop2)),0) AS vskvifyrra,
						  (SELECT COUNT(*) AS Expr1
						   FROM      Dagsuppgjor
						   WHERE   (fk_dagsetning = [Date]) AND (fk_shop = @shop)) AS uppgjor, @shop AS fk_shop,
							(SELECT c.currency
								FROM   shops as s, countries as c
								WHERE   (s.Id = @shop2 AND c.Name = s.Country)) AS Currency2
    FROM   AllDays 
	--FROM     Vidskiptadagar AS vskd1
	LEFT OUTER JOIN Vidskiptadagar AS vskd1 ON [DATE] = vskd1.dagsetning AND vskd1.fk_shop = @shop
	LEFT OUTER JOIN Sala AS Sala_1 ON [Date] = Sala_1.fk_dagsetning AND Sala_1.fk_shop = @shop
    LEFT OUTER JOIN Shops ON @shop = Shops.Id
	LEFT OUTER JOIN Countries ON Shops.Country = Countries.Name
	--WHERE  (vskd1.dagsetning = [Date]) and (vskd1.fk_shop = @shop)
	GROUP BY [Date], vskd1.Dagsetning, Currency, vskd1.Viğskiptavinir
	ORDER BY [Date]

delete from shops where name = 'Unknown'

exec sales_month 2015,02,1000,0,1001,0
