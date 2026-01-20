SELECT [Store No_] as Store,Date, MIN([Time]) as time, SUM([Total Rounded Amt_]) as total
                            from [GRENEDK].[dbo].[1000$Trans_ Sales Entry]
            where [Store No_] = 1000 and [Date] >= '11.15.2018' and [Date] <= '12.23.2018'
            GROUP BY [Store No_],Date, datepart(hh, [Time]), floor(datepart(n, [Time])/15)
            order by [Store No_],Date