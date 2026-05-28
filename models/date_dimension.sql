with date_dimension as (
    select
    date(to_timestamp(TRIM(STARTED_AT, '"'))) as started_date,
    hour(to_timestamp(TRIM(STARTED_AT, '"'))) as started_hour,
    dayofweek(to_timestamp(TRIM(STARTED_AT, '"'))) as started_day,
    dayname(to_timestamp(trim(ENDED_AT, '"'))) as ended_date,
    {{ my_new_project.day_type('ENDED_AT ') }} as day_category,
    month(to_timestamp(TRIM(STARTED_AT, '"'))) as month_start,
    {{ my_new_project.station_of_year('STARTED_AT') }} as station_of_year,
    {{is_today('STARTED_AT')}} as IS_TODAY
    from 
    {{ ref('bike_stg') }}
    where RIDE_ID != '"bikeid"' and STARTED_AT != '"starttime' and STARTED_AT != '"starttime"'
)
select * from date_dimension