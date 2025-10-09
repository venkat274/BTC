{% macro convert_to_usd(column_name) %}

{{column_name}} * (
select 
pricefrom {{ref('btc_max_usd')}}
where to_date(replace(snapped_at,'UTC','')) = current_date()

)

{% endmacro %}