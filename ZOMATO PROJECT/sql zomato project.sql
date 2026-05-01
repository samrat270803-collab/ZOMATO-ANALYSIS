create database zomato_analytics;
use zomato_analytics;
load data local infile 'C:\zomoto.csv'
into table zomato_raw
character set utf8mb4
fields terminated by ','
optionally enclosed by '"'
escaped by '\\'
lines terminated by '\r\n'
ignore 1 lines;
select count(*) from zomato_raw;

-- q1 find the number of restaurants based on city and country
select country_code,country,city,
count(*) as number_of_restaurants
from zomato_raw
group by country_code,country,city
order by country_code,country,city;

-- q2 number of restaurants based on year,quarter,month

select
YEAR(open_date)as year,
QUARTER(open_date) as quarter,
MONTH(open_date)as month,
count(*) as number_of_restaurants
from (
select str_to_date(datekey_opening, '%y_%m_%d') as open_date
from zomato_raw
) t
group by year,quarter,month
order by year,quarter,month;

-- q3 count of restaurants based on average rating

select
rating,
count(*) as number_of_restaurants
from zomato_raw
group by rating
order by rating;

-- q4 create bucket based on average price of reaasonable size

select
case
when average_cost_for_two < 200 then 'below 200'
when average_cost_for_two between 200 and 399 then '200-399'
when average_cost_for_two between 400 and 599 then '400-599'
when average_cost_for_two between 600 and 999 then '600-999'
else '1000 & above'
end as price_bucket,
count(*) as number_of_restaurants
from zomato_raw
where average_cost_for_two is not null
group by price_bucket
order by price_bucket;

-- q 5 percentage of restaurants based on has_table_booking

select
has_table_booking,
count(*) as number_of_restaurants,
round(count(*) * 100.0 / (select count(*) from zomato_raw),
2
) as percentage_of_restaurants
from zomato_raw
group by has_table_booking;

-- q6 percentage of restaurants based on has_online_delivery
select
has_online_delivery,
count(*) as number_of_restaurants,
round(
count(*) * 100.0 / (select count(*) from zomato_raw),
2
) as percentage_of_restaurants
from zomato_raw
group by has_online_delivery;







