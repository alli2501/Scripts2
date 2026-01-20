EXEC sp_helptext 'sales_month'
EXEC sales_month 2016,8,1001,364,1001,0

CREATE PROCEDURE sales_monthly2 
	@year int,
	@month int,
	@shop int,
	@daysToSubtract int,
	@shop2 int,
	@category int
AS 
    SET NOCOUNT ON;
    
	DECLARE @start_date DATETIME;
	DECLARE @end_date DATETIME;
	DECLARE @start_date_compare DATETIME;
	Set @start_date = CONVERT(datetime, CONVERT(char(4), @year) + '-' + CONVERT(varchar, @month) + '-01');
	Set @end_date = DATEADD(d, -1, DATEADD(m, DATEDIFF(m, 0, @start_date) + 1, 0));
	Set @start_date_compare = DATEADD(d, ROUND(@daysToSubtract / 364, 0) * -1, @start_date);
	IF ((@year % 4 = 0) AND (@month > 2)) or ((@year - 1) % 4 = 0 AND (@month <= 2))  
		Set @start_date_compare = DATEADD(d, -1, @start_date_compare);
	Set @start_date = CONVERT(datetime, CONVERT(char(4), YEAR(@start_date_compare)) + '-' + CONVERT(varchar, MONTH(@start_date_compare)) + '-' + CONVERT(varchar, DAY(@start_date_compare)));
	WITH    AllDays
          AS ( SELECT   @start_date AS [Date]
               UNION ALL
               SELECT   DATEADD(DAY, 1, [Date])
               FROM     AllDays
               WHERE    [Date] < @end_date )
	SELECT [Date] as Dagsetning, Countries.Currency, NULL as Fylgiskjal, ISNULL(vskd1.Viðskiptavinir,0) as Viðskiptavinir, ISNULL(SUM(Sala_1.Sala),0) AS Sala,
						  (SELECT ISNULL(SUM(Sala),0) AS Expr1
						   FROM      Sala
						   WHERE   (fk_dagsetning = [Date] - @daysToSubtract) AND (fk_shop = @shop2)) AS salaifyrra, ISNULL((SELECT Viðskiptavinir
						   FROM      Vidskiptadagar AS vskd2
						   WHERE   (Dagsetning = [Date] - @daysToSubtract) AND (fk_shop = @shop2)),0) AS vskvifyrra,
						  (SELECT COUNT(*) AS Expr1
						   FROM      Dagsuppgjor
						   WHERE   (fk_dagsetning = [Date]) AND (fk_shop = @shop)) AS uppgjor, @shop AS fk_shop,
							(SELECT c.currency
								FROM   shops as s, countries as c
								WHERE   (s.Id = @shop2 AND c.Name = s.Country)) AS Currency2,
						  (SELECT [Date] - @daysToSubtract) as DagsetningFyrra
	
    FROM   AllDays 
	LEFT OUTER JOIN Vidskiptadagar AS vskd1 ON [DATE] = vskd1.dagsetning AND vskd1.fk_shop = @shop
	LEFT OUTER JOIN Sala AS Sala_1 ON [Date] = Sala_1.fk_dagsetning AND Sala_1.fk_shop = @shop
    LEFT OUTER JOIN Shops ON @shop = Shops.Id

	LEFT OUTER JOIN Countries ON Shops.Country = Countries.Name
	GROUP BY [Date], vskd1.Dagsetning, Currency, vskd1.Viðskiptavinir
	ORDER BY [Date]