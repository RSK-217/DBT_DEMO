WITH CTE AS (

    SELECT
    
    TO_TIMESTAMP(STARTED_AT),
    DATE(TO_TIMESTAMP(STARTED_AT)) AS DATE_STARTED_AT,
    HOUR(TO_TIMESTAMP(STARTED_AT)) AS HOUR_STARTED_AT,
    CASE
        WHEN  DAYNAME(TO_TIMESTAMP(STARTED_AT)) in ('Sat','Sun')
        THEN 'Weekend'
        ELSE 'BusinessDay'
        END AS DAY_TYPE,
    CASE
        WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (12,1,2)
        THEN 'Winter'
        WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (3,4,5)
        THEN 'Spring'
        WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (6,7,8)
        THEN 'Summer'
        ELSE 'Fall'
        END AS SEASON
        
    from 
    {{ source('demo', 'bike')}}
    where STARTED_AT != 'started_at'
)

select 
* 
from CTE