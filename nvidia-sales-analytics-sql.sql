create database nvidia_sales_analysis;

use nvidia_sales_analysis;

#1. ¿Qué familia de GPU genera mayores ingresos?

select 
   gpu_family,
   sum(units_sold) as total_units,
   round(avg(revenue_usd),2) as avg_revenue_usd
from nvidia_gpu_sales
group by gpu_family
order by avg_revenue_usd desc;

#2.¿Qué región vende más unidades y genera mayores ingresos?
select
    region,
    sum(units_sold) as total_units,
    round(sum(revenue_usd),2) as total_revenue,
    round(avg(customer_satisfaction_score),2) as avg_satisfaction
from nvidia_gpu_sales
group by region
order by total_revenue desc;

#3.¿Qué canal de ventas obtiene mejores resultados?
select
    sales_channel,
    count(*) as total_sales,
    sum(units_sold) as total_units,
    round(sum(revenue_usd),2) as total_revenue,
    round(avg(customer_satisfaction_score),2) as avg_satisfaction
from nvidia_gpu_sales
group by sales_channel
order by total_revenue desc;

#4.¿Cómo afecta el estado del inventario a las ventas?
select
    stock_status,
    count(*) as total_orders,
    sum(units_sold) as total_units,
    round(avg(price_premium_pct),2) as avg_price_premium,
    round(avg(customer_satisfaction_score),2) as avg_satisfaction
from nvidia_gpu_sales
group by stock_status
order by total_units desc;

#5.¿Qué segmento de clientes genera más ingresos?
select
    customer_segment,
    count(*) as total_sales,
    sum(units_sold) as total_units,
    round(sum(revenue_usd),2) as total_revenue,
    round(avg(customer_satisfaction_score),2) as avg_satisfaction
from nvidia_gpu_sales
group by customer_segment
order by total_revenue desc;