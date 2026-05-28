with trp_fct as (
    select
    *
    from
    {{ ref('trip_facts') }} t
    left join {{ ref('daily_weather') }} w 
    on t.trip_date = w.WEATHER_DATE 
)

select * from trp_fct