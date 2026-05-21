with bike as (
    select
    date(to_timestamp(TRIM(STARTED_AT, '"'))) as started_date,
    hour(to_timestamp(TRIM(STARTED_AT, '"'))) as started_hour,
    dayofweek(to_timestamp(TRIM(STARTED_AT, '"'))) as started_day,
    dayname(to_timestamp(trim(ENDED_AT, '"'))) as ended_date,
    case
        when dayname(to_timestamp(trim(ENDED_AT, '"'))) in ('Sat','Sun') then 'Holiday'
        else 'Working day'
    End as day_category,
    month(to_timestamp(TRIM(STARTED_AT, '"'))) as month_start,
    case 
        when month(to_timestamp(TRIM(STARTED_AT, '"'))) in (12,1,2) then 'winter'
        when month(to_timestamp(TRIM(STARTED_AT, '"'))) in (3,4,5) then 'spring'
        when month(to_timestamp(TRIM(STARTED_AT, '"'))) in (6,7,8) then 'summer'
        else 'autumn'
    end as station_of_year
    from 
    {{ source('demo', 'bike') }}
    where RIDE_ID != '"bikeid"'
)
select * from bike