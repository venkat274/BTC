With Whales as(select 
output_address,
sum(output_value) as total_output_value,
count(*) as tx_count

from {{ ref('stg_btc_transactions') }} 

where output_value > 10

group by output_address
order by total_output_value desc
)

select 
W.output_address,
W.total_output_value,
W.tx_count,
 {{ convert_to_usd('W.total_output_value')}}as total_Sent_usd

 from Whales W

order by total_output_value desc