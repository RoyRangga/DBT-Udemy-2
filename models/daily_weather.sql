with daily_weather as (
    select
    date(TIME) as WEATHER_DATE,
    CITY,
    WEATHER,
    TEMP,
    PRESSURE,
    HUMIDITY
    from 
    {{ source('demo', 'weather') }}
),
agg_weather as (
    select 
    WEATHER_DATE,
    round(avg(TEMP), 2) as avg_temp,
    round(avg(PRESSURE), 2) as avg_pressure,
    round(avg(HUMIDITY), 2) as avg_humidity,
    WEATHER,
    count(WEATHER) as WEATHER_counted,
    row_number() over(partition by WEATHER_DATE order by count(WEATHER) desc) as rownum
    from 
    daily_weather
    group by WEATHER_DATE, WEATHER
    qualify row_number() over(partition by weather_date order by count(weather) desc) = 1
)

select * from agg_weather