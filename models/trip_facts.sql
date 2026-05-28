with trips_facts as (
    select
    RIDE_ID,
    START_STATIO_ID AS START_STATION_ID,
    END_STATION_ID,
    TRIM(MEMBER_CSUAL,'"') AS MEMBER_CASUAL,
    TRIM(STARTED_AT,'"') AS STARTED_AT, 
    TRIM(ENDED_AT,'"') AS ENDED_AT
    -- STARTED_AT,
    -- ENDED_AT
    from 
    {{ ref('bike_stg') }}
    where RIDE_ID not ilike '%bikeid%' and started_at not ilike '%start%'

),
TRIP_FACT_PROCCESSED AS (
    select 
    TRY_TO_TIMESTAMP_NTZ(STARTED_AT) as trip_date, 
    timestampdiff(second, TO_TIMESTAMP_NTZ(STARTED_AT), TO_TIMESTAMP_NTZ(ENDED_AT)) as trip_duration,
    *
    from 
    trips_facts
)
select * from TRIP_FACT_PROCCESSED