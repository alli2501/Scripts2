EXEC sp_helptext 'sales_monthly'

CREATE PROCEDURE sales_yearly 
	@shop1 int,
	@shop2 int,
	@category int
AS 
    SET NOCOUNT ON;
	SELECT YEAR(Dagsetning) AS timabil, SUM(vskv) AS vskv, SUM(Sala) AS sala, SUM(Sala) / SUM(vskv) AS medaltal, SUM(salaifyrra) AS salaifyrra, SUM(vskvifyrra) AS vskvifyrra, SUM(uppgjor) AS uppgjor, fk_shop
	FROM     (SELECT vskd1.Dagsetning, vskd1.Viðskiptavinir AS vskv, SUM(Sala_1.Sala) AS Sala, SUM(Sala_1.Sala) / vskd1.Viðskiptavinir AS Medaltal,
											(SELECT ISNULL(SUM(Sala),0) AS Expr1
											 FROM      Sala
											 WHERE (fk_dagsetning = vskd1.Dagsetning) AND (fk_shop = @shop2) 
											 AND ((@category = 0) OR (fk_voruflokkur = @category))) AS salaifyrra,
											ISNULL((SELECT Viðskiptavinir
											 FROM     Vidskiptadagar AS vskd2
											 WHERE   (Dagsetning = vskd1.Dagsetning) AND (fk_shop = @shop2)),0) AS vskvifyrra,
											(SELECT COUNT(*) AS Expr1
											 FROM      Dagsuppgjor
											 WHERE   (fk_dagsetning = vskd1.Dagsetning) AND (fk_shop = @shop1)) AS uppgjor, vskd1.fk_shop
					  FROM      Vidskiptadagar AS vskd1 INNER JOIN
										Sala AS Sala_1 ON vskd1.Dagsetning = Sala_1.fk_dagsetning AND vskd1.fk_shop = Sala_1.fk_shop
					  WHERE (vskd1.fk_shop = @shop1) 
					  AND ((@category = 0) OR (Sala_1.fk_voruflokkur = @category))
					  GROUP BY vskd1.Dagsetning, vskd1.Viðskiptavinir, vskd1.Fylgiskjal, vskd1.fk_shop) AS tafla
	GROUP BY YEAR(Dagsetning), fk_shop
	ORDER BY CAST(YEAR(Dagsetning) AS decimal(10, 0))
