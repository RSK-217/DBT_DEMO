
{%macro get_season(x)%}
    
    CASE
        WHEN MONTH(TO_TIMESTAMP({{x}})) in (12,1,2)
        THEN 'Winter'
        WHEN MONTH(TO_TIMESTAMP({{x}})) in (3,4,5)
        THEN 'Spring'
        WHEN MONTH(TO_TIMESTAMP({{x}})) in (6,7,8)
        THEN 'Summer'
        ELSE 'Fall'
    END
       

{%endmacro%}

{%macro get_day_type(x)%}
    CASE
        WHEN  DAYNAME(TO_TIMESTAMP({{x}})) in ('Sat','Sun')
        THEN 'Weekend'
        ELSE 'BusinessDay'
    END
{%endmacro%}