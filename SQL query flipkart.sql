-- Q1) Find the total number of records?
select count(*) from flipkart_sales;

-- Q2) Find the total numbers of categories? 
select count(distinct category) as Total_Categories from flipkart_sales;

-- Q3) Find total number of brands?
select count(distinct brand) as Total_Brands from flipkart_sales;

-- Q4) Find total number of sellers and cities?
select count(distinct seller) as Total_sellers, count(distinct seller_city) as 
Total_seller_Cities from flipkart_sales;

-- Q5) Find total revenue generated?
select sum(final_price) as Total_Revenue from flipkart_sales;

-- Q6) Find total units sold?
select sum(units_sold) as Total_unit_sold from flipkart_sales;

-- Q7) Find revenue generated each year?
select year(listing_date) as Years, sum(final_price) as Total_Revenue from flipkart_sales
group by Years order by years;

-- Q8) Find units sold by each year?
select year(listing_date) as Years, sum(units_sold) as Total_Units from flipkart_sales group by
years order by years;

-- Q9) Find the top 5 categories by revenue? 
select category, sum(final_price) as Total_Revenue from flipkart_sales group by category 
order by Total_Revenue desc limit 5;

-- Q10) Find the top 5 categories by units sold? 
select category, sum(units_sold) as Total_Units from flipkart_sales group by category 
order by Total_Units desc limit 5;

-- Q11) Find average rating of each categories?
select category, avg(rating) as Avg_Rating from flipkart_sales group by category order by
Avg_Rating desc;

-- Q12) Find top 5 brands by revenue?
select Brand, sum(final_price) as Total_Revenue from flipkart_sales group by Brand order by 
Total_Revenue desc limit 5;

-- Q13) Find top 5 brands by unit sold?
select Brand, sum(units_sold) as Units_Sold from flipkart_sales group by Brand order by 
units_sold desc limit 5;

-- Q14) Find top 5 brands by rating?
select Brand, round(avg(rating),2) as avg_rating from flipkart_sales group by Brand order by 
avg_rating desc limit 5;

-- Q15) Find top 5 sellers by revenue?
select Seller, sum(final_price) as Total_Revenue from flipkart_sales group by Seller order by 
Total_Revenue desc limit 5;

-- Q16) Find top 5 sellers by unit sold? 
select Seller, sum(units_sold) as Units_Sold from flipkart_sales group by Seller order by 
units_sold desc limit 5;

-- Q17) Find top 5 cities by revenue?
select seller_city, sum(final_price) as Total_Revenue from flipkart_sales group by seller_city 
order by Total_Revenue desc limit 5;

-- Q18) Find top 5 cities by unit sold?
select seller_city, sum(units_sold) as Units_Sold from flipkart_sales group by seller_city 
order by units_sold desc limit 5;

-- Q19) Find top seller in each cities?
select seller_city, seller, Revenue from (select seller_city, seller,
sum(final_price) as Revenue,dense_rank()over(partition by seller_city order by sum(final_price)
desc) as rnk from flipkart_sales group by seller_city, seller)t where rnk = 1;

-- Q20) Find each year top 3 performing brand?
select * from (select year(listing_date) as Year, Brand, sum(final_price) as Total_Revenue, dense_rank()
over(partition by year(listing_date) order by sum(final_price) desc) as rnk from flipkart_sales group by
year(listing_date),brand)t where rnk <= 3;

-- Q21) Find each brand top 3 performing categories?
select * from (select Brand, category, sum(final_price) as Total_Revenue, dense_rank()over(partition by
brand order by sum(final_price) desc) as rnk from flipkart_sales group by brand, category)t 
where rnk <= 3;

-- Q22) Find overall average , maximum and minimum delivery days?
select round(avg(delivery_days),2) as avg_delivery_days, max(delivery_days) as max_days, min(delivery_days)
as min_days from flipkart_sales;







