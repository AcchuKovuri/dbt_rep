{{config(materialized='incremental',
         unique_key='Doctor_id')}}

select * from {{source('stg_2_target','doctors')}}
