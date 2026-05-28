with station_bike as (
    select
    RIDE_ID,
    TO_TIMESTAMP_NTZ(TRIM(STARTED_AT, '"')) AS STARTED_AT_TRIM,
    TO_TIMESTAMP_NTZ(TRIM(ENDED_AT, '"')) AS ENDED_AT_TRIM,
    TRIM(START_STATION_NAME, '"') AS START_STATION_NAME_TRIM,
    START_STATIO_ID AS START_STATION_ID,
    TRIM(END_STATION_NAME, '"') AS END_STATION_NAME_TRIM,
    END_STATION_ID,
    TRIM(MEMBER_CSUAL, '"') AS MEMBER_TYPE
    from 
    {{ ref('bike_stg') }}
    where RIDE_ID != '"bikeid"'
)
select * from station_bike