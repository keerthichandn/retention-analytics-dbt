{{ config(materialized='table') }}

with valid_orders as (
    select
        user_id,
        date_trunc(date(created_at), month) as order_month
    from {{ ref('stg_orders') }}
    where status not in ('Cancelled', 'Returned')
),

first_orders as (
    select
        user_id,
        min(order_month) as cohort_month
    from valid_orders
    group by user_id
),

activity as (
    select distinct
        v.user_id,
        f.cohort_month,
        date_diff(v.order_month, f.cohort_month, month) as months_since_first_order
    from valid_orders as v
    inner join first_orders as f
        on v.user_id = f.user_id
),

cohort_sizes as (
    select
        cohort_month,
        count(distinct user_id) as cohort_size
    from first_orders
    group by cohort_month
)

select
    a.cohort_month,
    a.months_since_first_order,
    c.cohort_size,
    count(distinct a.user_id) as active_customers,
    safe_divide(count(distinct a.user_id), c.cohort_size) as retention_rate
from activity as a
inner join cohort_sizes as c
    on a.cohort_month = c.cohort_month
group by
    a.cohort_month,
    a.months_since_first_order,
    c.cohort_size
