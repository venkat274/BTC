{{ config(
    materialized = 'incremental',
    incremental_strategy = 'append',
    unique_key = 'HASH_KEY'
) }}

with flattened_outputs as (
SELECT

tx.HASH_KEY,
tx.BLOCK_TIMESTAMP,
tx.IS_COINBASE,
f.value:address::STRING as output_address,
f.value:value::FLOAT as output_value

from  {{ ref('stg_btc') }} tx,

LATERAL FLATTEN(input => outputs) f

WHERE f.value:address IS NOT NULL
 
{% if is_incremental() %}

and tx.BLOCK_TIMESTAMP >= (
  SELECT max(BLOCK_TIMESTAMP)
  FROM {{ this }}
)
{% endif %}

)

select
HASH_KEY,
BLOCK_TIMESTAMP,
IS_COINBASE,
output_address,
output_value
from flattened_outputs