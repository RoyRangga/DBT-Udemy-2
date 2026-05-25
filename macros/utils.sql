{% macro is_today(x) %}
    case 
        when to_timestamp(TRIM({{x}}, '"')) < CURRENT_DATE then 'past'
        when to_timestamp(TRIM({{x}}, '"')) = CURRENT_DATE then 'today'
        else 'invalid_date'
    end
{% endmacro %}

{% macro station_of_year(x)%}
    case 
        when month(to_timestamp(TRIM({{x}}, '"'))) in (12,1,2) then 'winter'
        when month(to_timestamp(TRIM({{x}}, '"'))) in (3,4,5) then 'spring'
        when month(to_timestamp(TRIM({{x}}, '"'))) in (6,7,8) then 'summer'
        else 'autumn'
    end
{% endmacro %}

{% macro day_type(x) %}
    case
        when dayname(to_timestamp(trim({{x}}, '"'))) in ('Sat','Sun') then 'Holiday'
        else 'Working day'
    End
{% endmacro %}