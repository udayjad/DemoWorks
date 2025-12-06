-- Q1. who is the senior most employee based on the job title?

select * from employee
order by levels desc
limit 1

-- Q2. Which countries have the most invoices?

select count(*) as c, billing_country
	from invoice
group by billing_country
order by c desc

-- Q3. What are top 3 values of total invoices?

select total 
from invoice 
	order by total desc
limit 3

-- Q4. : Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. 
-- Write a query that returns one city that has the highest sum of invoice totals. 
-- Return both the city name & sum of all invoice totals */

select billing_city, sum(total) as c
from invoice
group by billing_city
order by c desc
limit 1

-- Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer. 
-- Write a query that returns the person who has spent the most money.

select first_name, last_name, customer.customer_id, sum(total) as total_spending
from customer
Join invoice on invoice.customer_id = customer.customer_id
group by customer.customer_id
order by total_spending
limit 1



