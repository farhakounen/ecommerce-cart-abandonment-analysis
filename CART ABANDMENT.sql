create table cart_abandonment (
    user_id integer,
    session_id integer,
    date date,
    month varchar(20),
    channel varchar(50),
    campaign_type varchar(50),
    device varchar(30),
    user_type varchar(30),
    region varchar(30),
    viewed_product integer,
    added_to_cart integer,
    checkout_started integer,
    purchase_completed integer,
    discount_applied integer,
    order_value numeric(12,2),
    revenue numeric(12,2),
    cart_abandoned integer
);


select * from cart_abandonment

--Funnel and conversion--
---- Business Analysis 1: Overall Conversion Funnel
with funnel as (
    select
        1 as stage_order,
        'Website Sessions' as stage,
        count(*) as stage_count
    from cart_abandonment

    union all

    select
        2,
        'Product Views',
        count(*) filter (where viewed_product = 1)
    from cart_abandonment

    union all

    select
        3,
        'Added to Cart',
        count(*) filter (where added_to_cart = 1)
    from cart_abandonment

    union all

    select
        4,
        'Checkout Started',
        count(*) filter (where checkout_started = 1)
    from cart_abandonment

    union all

    select
        5,
        'Purchase Completed',
        count(*) filter (where purchase_completed = 1)
    from cart_abandonment
),

funnel_analysis as (
    select
        stage_order,
        stage,
        stage_count,
        lead(stage_count) over (order by stage_order) as next_stage_count
    from funnel
)

select
    stage,
    stage_count,
    next_stage_count,
    stage_count - next_stage_count as drop_off_count,

    round(
        100.0 * next_stage_count / nullif(stage_count, 0),
        2
    ) as conversion_rate,

    round(
        100.0 * (stage_count - next_stage_count)
        / nullif(stage_count, 0),
        2
    ) as drop_off_percentage

from funnel_analysis
order by stage_order;

-- Business Analysis 2: Monthly Cart Abandonment Trends

with monthly_data as (
    select
        date_trunc('month', date) as month,

        count(*) filter (
            where added_to_cart = 1
        ) as total_carts,

        count(*) filter (
            where cart_abandoned = 1
        ) as abandoned_carts,

        count(*) filter (
            where added_to_cart = 1
            and purchase_completed = 1
        ) as completed_purchases

    from cart_abandonment
    group by 1
),

monthly_rates as (
    select
        month,
        total_carts,
        abandoned_carts,
        completed_purchases,

        round(
            100.0 * abandoned_carts / nullif(total_carts, 0),
            2
        ) as abandonment_rate,

        round(
            100.0 * completed_purchases / nullif(total_carts, 0),
            2
        ) as cart_to_purchase_rate

    from monthly_data
),

monthly_comparison as (
    select
        *,
        lag(abandonment_rate) over (
            order by month
        ) as previous_month_rate
    from monthly_rates
)

select
    to_char(month, 'Mon YYYY') as month,
    total_carts,
    abandoned_carts,
    completed_purchases,
    abandonment_rate,
    cart_to_purchase_rate,

    round(
        abandonment_rate - previous_month_rate,
        2
    ) as change_in_abandonment_pp

from monthly_comparison

--How does cart abandonment behaviour differ between new and returning customers, and which customer segment has a higher cart abandonment rate?
-- Business Analysis 3: Customer Type and Cart Abandonment

select
    user_type,

    count(*) as total_sessions,

    count(*) filter (
        where added_to_cart = 1
    ) as total_carts,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    count(*) filter (
        where added_to_cart = 1
        and purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where cart_abandoned = 1
        )
        / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as abandonment_rate,

    round(
        100.0 * count(*) filter (
            where added_to_cart = 1
            and purchase_completed = 1
        )
        / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as cart_conversion_rate

from cart_abandonment
group by user_type
order by abandonment_rate desc;

--How does cart abandonment behaviour differ between mobile and desktop users, and which device category has a higher cart abandonment rate?
-- Business Analysis 4: Device-wise Cart Abandonment

select
    device,

    count(*) as total_sessions,

    count(*) filter (
        where added_to_cart = 1
    ) as total_carts,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    count(*) filter (
        where added_to_cart = 1
        and purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where cart_abandoned = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as abandonment_rate,

    round(
        100.0 * count(*) filter (
            where added_to_cart = 1
            and purchase_completed = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as cart_conversion_rate

from cart_abandonment
group by device
order by abandonment_rate desc

--Which marketing channels and campaign types generate the highest cart abandonment rates, and which deliver the best purchase conversion and revenue performance?
-- Business Analysis 5: Marketing Channel Performance

select
    channel,

    count(*) as total_sessions,

    count(*) filter (
        where added_to_cart = 1
    ) as total_carts,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    count(*) filter (
        where purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where cart_abandoned = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as abandonment_rate,

    round(
        100.0 * count(*) filter (
            where purchase_completed = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as cart_conversion_rate,

    round(
        sum(revenue) filter (
            where purchase_completed = 1
        ),
        2
    ) as total_revenue,

    round(
        avg(order_value) filter (
            where purchase_completed = 1
        ),
        2
    ) as average_order_value

from cart_abandonment
group by channel
order by total_revenue desc;

--Which campaign types generate the highest purchase conversion and revenue, and which campaign types experience the highest cart abandonment?
-- Business Analysis 6: Campaign Type Performance

select
    campaign_type,

    count(*) as total_sessions,

    count(*) filter (
        where added_to_cart = 1
    ) as total_carts,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    count(*) filter (
        where purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where cart_abandoned = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as abandonment_rate,

    round(
        100.0 * count(*) filter (
            where purchase_completed = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as cart_conversion_rate,

    round(
        sum(revenue) filter (
            where purchase_completed = 1
        ),
        2
    ) as total_revenue

from cart_abandonment
group by campaign_type
order by total_revenue desc;

--How does cart abandonment and purchase conversion differ between Metro and Non-Metro customers, and which region contributes more to revenue?
-- Business Analysis 7: Regional Cart Abandonment

select
    region,

    count(*) as total_sessions,

    count(*) filter (
        where added_to_cart = 1
    ) as total_carts,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    count(*) filter (
        where purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where cart_abandoned = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as abandonment_rate,

    round(
        100.0 * count(*) filter (
            where added_to_cart = 1
            and purchase_completed = 1
        ) / nullif(
            count(*) filter (where added_to_cart = 1), 0
        ),
        2
    ) as cart_conversion_rate,

    round(
        sum(revenue) filter (
            where purchase_completed = 1
        ),
        2
    ) as total_revenue,

    round(
        avg(order_value) filter (
            where purchase_completed = 1
        ),
        2
    ) as average_order_value

from cart_abandonment
group by region
order by abandonment_rate desc;

--What is the estimated monetary value of abandoned shopping carts, and how does this potential cart value at risk vary across marketing channels and months?
-- Business Analysis 8: Potential Value of Abandoned Carts

select
    channel,

    count(*) filter (
        where cart_abandoned = 1
    ) as abandoned_carts,

    round(
        sum(order_value) filter (
            where cart_abandoned = 1
        ),
        2
    ) as potential_cart_value,

    round(
        avg(order_value) filter (
            where cart_abandoned = 1
        ),
        2
    ) as average_abandoned_cart_value

from cart_abandonment
group by channel
order by potential_cart_value desc;

--How does the potential monetary value associated with abandoned carts change month over month, and which months have the highest cart value at risk?
-- Business Analysis 9: Monthly Abandoned Cart Value Trend

with monthly_cart_value as (
    select
        date_trunc('month', date) as month,

        count(*) filter (
            where cart_abandoned = 1
        ) as abandoned_carts,

        sum(order_value) filter (
            where cart_abandoned = 1
        ) as potential_cart_value

    from cart_abandonment
    group by date_trunc('month', date)
),

monthly_comparison as (
    select
        month,
        abandoned_carts,
        potential_cart_value,

        lag(potential_cart_value) over (
            order by month
        ) as previous_month_value

    from monthly_cart_value
)

select
    to_char(month, 'Mon YYYY') as month,
    abandoned_carts,

    round(potential_cart_value, 2) as potential_cart_value,

    round(previous_month_value, 2) as previous_month_value,

    round(
        potential_cart_value - previous_month_value,
        2
    ) as change_in_value,

    round(
        100.0 * (
            potential_cart_value - previous_month_value
        ) / nullif(previous_month_value, 0),
        2
    ) as change_percentage

from monthly_comparison
order by monthly_comparison.month;

--How does discount application relate to purchase conversion, average order value and revenue, and how does purchasing behaviour differ between discounted and non-discounted sessions?
-- Business Analysis 10: Discount Effectiveness

select
    case
        when discount_applied = 1 then 'Discounted'
        else 'Non-Discounted'
    end as discount_status,

    count(*) as total_sessions,

    count(*) filter (
        where purchase_completed = 1
    ) as completed_purchases,

    round(
        100.0 * count(*) filter (
            where purchase_completed = 1
        ) / nullif(count(*), 0),
        2
    ) as purchase_conversion_rate,

    round(
        avg(order_value) filter (
            where purchase_completed = 1
        ),
        2
    ) as average_order_value,

    round(
        sum(revenue) filter (
            where purchase_completed = 1
        ),
        2
    ) as total_revenue,

    round(
        sum(revenue) / nullif(count(*), 0),
        2
    ) as revenue_per_session

from cart_abandonment
group by discount_applied
order by discount_applied desc;

--Are discounts being recorded only for completed purchases, or do customers also receive discounts during sessions that do not result in purchases?
-- Validate discount assignment against purchase completion

select
    discount_applied,

    purchase_completed,

    count(*) as total_sessions

from cart_abandonment

group by
    discount_applied,
    purchase_completed

order by
    discount_applied desc,
    purchase_completed;
