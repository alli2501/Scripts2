exec sales_monthly 2016,1001,0,1000,0

exec sales_monthly2 2016,1001,0,1000,0

ALTER PROCEDURE sales_monthly2 
	@year int,
	@shop1 int,
	@daysToSubtract int,
	@shop2 int,
	@category int
AS 
    SET NOCOUNT ON;
select timabil, max(Currency) as Currency, max(Currency2) as Currency2, max(vskv) as vskv, max(sala) as sala, 0 as medaltal, max(salaifyrra) as salaifyrra, max(vskvifyrra) as vskvifyrra, 0 as uppgjor, fk_shop from
(
	SELECT MONTH(Dagsetning) AS timabil, 
			(SELECT c.currency
				 FROM   shops as s, countries as c
				 WHERE   (s.Id = @shop2 AND c.Name = s.Country)) AS Currency,
		    '' as Currency2,
			0 AS vskv, 
			SUM(Sala) AS sala, 
			0 AS medaltal, 
			0 as salaifyrra, 
			0 as vskvifyrra, 
			vskd1.fk_shop
					  FROM      Vidskiptadagar AS vskd1 
					  INNER JOIN Sala AS Sala_1 ON vskd1.Dagsetning = Sala_1.fk_dagsetning AND vskd1.fk_shop = Sala_1.fk_shop
					  INNER JOIN Shops ON vskd1.fk_shop = Shops.Id
					  INNER JOIN Countries ON Shops.Country = Countries.Name
					  WHERE   (YEAR(vskd1.Dagsetning) = @year) 
					  AND (vskd1.fk_shop = @shop1) 
	GROUP BY MONTH(Dagsetning), vskd1.fk_shop
	union
	SELECT MONTH(Dagsetning) AS timabil, 
		    '' as Currency,
			(SELECT c.currency
				 FROM   shops as s, countries as c
				 WHERE   (s.Id = @shop2 AND c.Name = s.Country)) AS Currency2,
			0 AS vskv, 
			0 as sala, 
			0 AS medaltal, 
			SUM(Sala) AS salaifyrra, 
			0 as vskvifyrra, 
			@shop1
					  FROM      Vidskiptadagar AS vskd1 
					  INNER JOIN Sala AS Sala_1 ON vskd1.Dagsetning = Sala_1.fk_dagsetning AND vskd1.fk_shop = Sala_1.fk_shop
					  INNER JOIN Shops ON vskd1.fk_shop = Shops.Id
					  INNER JOIN Countries ON Shops.Country = Countries.Name
					  WHERE   (YEAR(vskd1.Dagsetning) = @year - ROUND(@daysToSubtract / 364, 0)) 
					  AND (vskd1.fk_shop = @shop2) 
	GROUP BY MONTH(Dagsetning), vskd1.fk_shop
	union
	SELECT MONTH(Dagsetning) as timabil, '' as Currency, '' as Currency2, SUM(Viðskiptavinir) as vskv, 0 as sala, 0 as medaltal, 0 as salaifyrra, 0 as vskvifyrra, fk_shop
	FROM Vidskiptadagar where fk_shop=@shop1 and YEAR(Dagsetning) = @year
	GROUP BY MONTH(Dagsetning), fk_shop
	union
	SELECT MONTH(Dagsetning) as timabil, '' as Currency, '' as Currency2, 0 as vskv, 0 as sala, 0 as medaltal, 0 as salaifyrra, SUM(Viðskiptavinir) as vskvifyrra, @shop1
	FROM Vidskiptadagar where fk_shop=@shop2 and YEAR(Dagsetning) = @year - ROUND(@daysToSubtract / 364, 0)
	GROUP BY MONTH(Dagsetning), fk_shop
) as tafla
group by timabil, fk_shop
having max(sala) > 0

CREATE PROCEDURE sales_monthly 
	@year int,
	@shop1 int,
	@daysToSubtract int,
	@shop2 int,
	@category int
AS 
    SET NOCOUNT ON;
	SELECT MONTH(Dagsetning) AS timabil, Currency, Currency2, SUM(vskv) AS vskv, SUM(Sala) AS sala, SUM(Sala) / SUM(vskv) AS medaltal, SUM(salaifyrra) AS salaifyrra, SUM(vskvifyrra) AS vskvifyrra, SUM(uppgjor) AS uppgjor, fk_shop
	FROM     (SELECT vskd1.Dagsetning, Currency, vskd1.Viðskiptavinir AS vskv, SUM(Sala_1.Sala) AS Sala, SUM(Sala_1.Sala) / vskd1.Viðskiptavinir AS Medaltal,
											(SELECT ISNULL(SUM(Sala),0) AS Expr1
											 FROM      Sala
											 WHERE   (fk_dagsetning = vskd1.Dagsetning - CAST(CAST( @daysToSubtract AS INT) AS DATETIME)) 
											 AND (fk_shop = @shop2) 
											 AND ((@category = 0) OR (fk_voruflokkur = @category))) AS salaifyrra,
											ISNULL((SELECT Viðskiptavinir
											 FROM      Vidskiptadagar AS vskd2
											 WHERE   (Dagsetning = vskd1.Dagsetning - CAST(CAST( @daysToSubtract AS INT) AS DATETIME)) AND (fk_shop = @shop2)),0) AS vskvifyrra,
											(SELECT COUNT(*) AS Expr1
											 FROM      Dagsuppgjor
											 WHERE   (fk_dagsetning = vskd1.Dagsetning) AND (fk_shop = @shop1)) AS uppgjor, vskd1.fk_shop,
											(SELECT c.currency
											 FROM   shops as s, countries as c
											 WHERE   (s.Id = @shop2 AND c.Name = s.Country)) AS Currency2
					  FROM      Vidskiptadagar AS vskd1 
					  INNER JOIN Sala AS Sala_1 ON vskd1.Dagsetning = Sala_1.fk_dagsetning AND vskd1.fk_shop = Sala_1.fk_shop
					  INNER JOIN Shops ON vskd1.fk_shop = Shops.Id
					  INNER JOIN Countries ON Shops.Country = Countries.Name
					  WHERE   (YEAR(vskd1.Dagsetning) = @year) 
					  AND (vskd1.fk_shop = @shop1) 
					  AND ((@category = 0) OR (Sala_1.fk_voruflokkur = @category))
					  GROUP BY vskd1.Dagsetning, Currency, vskd1.Viðskiptavinir, vskd1.Fylgiskjal, vskd1.fk_shop) AS tafla
	GROUP BY MONTH(Dagsetning), Currency, Currency2, fk_shop
	ORDER BY CAST(MONTH(Dagsetning) AS decimal(10, 0))
