select * from customers;
select * from books;
select * from orders;

-- KPI 1: Total Revenue
select sum(total_amount) as total_revenue
from orders;

-- KPI 2: Total Books Sold
select sum(quantity) as total_books_sold
from orders;

-- KPI 3: Total Orders
select count(order_id) as total_orders
from orders;

--KPI 4: Average Order value
select round(avg(total_amount),2) as average_order_value
from orders;

-- KPI 5: Unique Customers
select count(distinct customer_id) as unique_customers
from orders;

-- KPI 6: Top 10 Customers by Revenue
select c.name, sum(o.total_amount) as total_spent
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.name
order by total_spent desc
limit 10;

-- KPI 7: Top 10 Best-Selling books
select b.title, sum(o.quantity) as books_sold
from books b
join orders o
on b.book_id = o.book_id
group by b.title
order by books_sold desc
limit 10;

-- KPI 8: Top 10 Revenue Generating Books
select b.title, sum(o.total_amount) as revenue
from books b
join orders o
on b.book_id = o.book_id
group by b.title
order by revenue desc
limit 10;

-- KPI 9: Revenue by Genre
select genre, round(sum(o.total_amount),2) as revenue
from books b
join orders o
on b.book_id = o.book_id
group by genre
order by revenue desc;

-- KPI 10: Top Authors by Revenue
select author, round(sum(o.total_amount),2) as revenue
from books b
join orders o
on b.book_id = o.book_id
group by author
order by revenue desc
limit 10;

-- KPI 11: Monthly Sales Trend
select date_trunc('month',order_date) as month,
round(sum(total_amount),2) as revenue
from orders
group by month
order by month;

-- KPI 12: Low Stock Books
select title, stock
from books
order by stock asc
limit 10;

-- KPI 13: Customer Ranking
select c.name, sum(o.total_amount) as spending, 
rank() over(
order by sum(o.total_amount) desc
) as customer_rank
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.name;

-- KPI 14: Total Books Sold per Genre
select b.genre, sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id = b.book_id
group by b.genre;

-- KPI 15: Most Frequently Ordered Books
select b.title, sum(o.quantity) as order_count
from orders o
join books b on o.book_id = b.book_id
group by b.title
order by order_count desc
limit 1;

-- KPI 16: Customers with >=2 Orders
select c.name, count(o.order_id) as order_count
from orders o
join customers c on o.customer_id = c.customer_id
group by c.name
having count(o.order_id)>=2;

-- KPI 17: Total Books Sold by Each Author
select b.author, sum(o.quantity) as total_sold
from orders o
join books b on o.book_id = b.book_id
group by b.author;

-- KPI 18: Cities of Customers Who Spent > $300
select distinct c.city, sum(o.total_amount) as total_spent
from orders o
join customers c on o.customer_id = c.customer_id
group by c.city
having sum(o.total_amount)> 300;

-- KPI 19: Customer Who Spent The Most
select c.name, sum(o.total_amount) as total_spent
from orders o
join customers c on o.customer_id = c.customer_id
group by c.name
order by total_spent desc
limit 1;

-- KPI 20: Stock Remaining After Fulfilling Orders
select b.title, b.stock - coalesce(sum(o.quantity),0) as remaining_stock
from books b
join orders o on b.book_id = o.book_id
group by b.title, b.stock
order by remaining_stock asc
limit 5;

-- KPI 21: Running Revenue
select order_date, total_amount, 
sum(total_amount) over(
order by order_date) as running_revenue
from orders;

-- KPI 22: Top 3 Customers
with customer_spending as 
(
select c.name, sum(o.total_amount) spending
from customers c 
join orders o
on c.customer_id = o.customer_id
group by c.name
)

select * from customer_spending
order by spending desc
limit 3;

-- KPI 23: Customer Segmentation
select customer_id, sum(total_amount) spending,
case
when sum(total_amount) >= 500 then 'High Value'
when sum(total_amount) >= 200 then 'Medium Value'
else 'low value'
end as customer_segment
from orders
group by customer_id;
