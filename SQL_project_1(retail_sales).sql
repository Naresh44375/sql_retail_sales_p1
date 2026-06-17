select * from [dbo].[retail_sales]



---checking Null Values in Every Column
select * from [dbo].[retail_sales]
where
	[transactions_id] is null
	or
	[sale_date] is null
	or
	[sale_time] is null
	or
	[customer_id] is null
	or
	[gender] is null
	or
	[age] is null
	or
	[category] is null
	or
	[quantiy] is null
	or
	[price_per_unit] is null
	or
	[cogs] is null
	or
	[total_sale] is null
	--- HERE WE FOUND SOME NULL VALUES IN COLUMN(AGE,QUANTITY,PRICE_PER_UNIT,CAGS,TOTAL_SALE)

	--- NOW DELETE THE NULL RECORDS
	DELETE  FROM [dbo].[retail_sales]
	where
	[transactions_id] is null
	or
	[sale_date] is null
	or
	[sale_time] is null
	or
	[customer_id] is null
	or
	[gender] is null
	or
	[age] is null
	or
	[category] is null
	or
	[quantiy] is null
	or
	[price_per_unit] is null
	or
	[cogs] is null
	or
	[total_sale] is null


--- ( DATA EXPLORATION )


	--- HOW MANY SALES WE HAVE
	SELECT COUNT(*) AS TOTAL_SALES FROM [dbo].[retail_sales]

	--- HOW MANY UNIQUE CUSTOMERS WE HAVE
	SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS FROM retail_sales

	--- HOW MANY CATEGORY WE HAVE
	SELECT COUNT(DISTINCT category) AS NO_OF_CATEGORY FROM 

	SELECT DISTINCT CATEGORY FROM retail_sales


---( DATA ANALYSIS & BUSINESS KEY PROBLEMS & ANSWERS )

	---1.Write a Sql query to retrieve all columns for sales made on '2022-11-05'
	select *
	from retail_sales
	where [sale_date] = '2022-11-05'

	---2.write a sql query to retrieve all transactions where the category is 'Clothing' and the
	   --quantity sold is more than 4 in the month of NOV-2022

	   select * 
	   from retail_sales
	   where [category] = 'clothing'
	   and
	   format([sale_date],'yyyy-MM') = '2022-11'
	   and
	   [quantiy] >=4

   ---3 write a sql query to calculate the total sales (total_sale) for each category.
     
	   select [category], 
	   sum([total_sale]) as Total_sales,
	   count([total_sale]) as NO_Sales
	   from [dbo].[retail_sales]
	   group by [category]
	   order by 1

   ---4 write a sql query to find the average age of customers who purchased items from the 'Beauty' category.
	   
	   select avg(age) as avg_age
	   from retail_sales
	   where [category] = 'Beauty'

   ---5 write a sql query to find all transactions where the total_sale is greather than 1000
		
		select * from retail_sales
		where [total_sale] > 1000

   --- 6 Write a sql query to find the total number of transactions (transaction_id) made by each gender in each category.
		
		select 
		category,gender,
		count([transactions_id]) as total_transactions
		from [dbo].[retail_sales]
		group  by
		[category],[gender]
		order by 1

   --- 7 write a sql query to calculate the average sale for each month.find out best selling minth in each year
   select year,month,total_sales
   from
   (
       select 
	    datepart(yyyy,([sale_date]))as year,
	    datepart(MM,([sale_date]))as month,
	    round(avg(total_sale),2) as total_sales,
		rank() over (partition by  datepart(yyyy,([sale_date])) order by avg(total_sale) desc) as rank
	   from retail_sales
	   group by 
	   datepart(YEAR, sale_date),
       datepart(MONTH, sale_date)
	   ) as t
	   where t.rank = 1
	 
   --- 8 write a sql query to find the top 5 customers based on the highest total sales
   SELECT TOP 5
    customer_id,
    SUM(total_sale) AS total_sales
	FROM retail_sales
	GROUP BY customer_id
	ORDER BY SUM(total_sale) DESC
	--- 9 write a sql query to find the number of unique customers who purchased items from each category.
	select 
	category,
	count(distinct customer_id) as cnt_unique
	from retail_sales
	group by category


	--- 10 write a sql query to create each shift and number of orders (example morning <=12,afternoon between 12 & 17, evening>17)
	with hourly_sale
	as
	(
	select *,
	case 
		when datepart(hh,[sale_time]) < 12 then 'morning'
		when datepart(hh,[sale_time]) between 12 and 17 then 'afternoon'
		else 'evening'
		end as shift
	from retail_sales
	)
	select shift,count(*) as total_orders from hourly_sale
	group by shift

	--- END PRJECT