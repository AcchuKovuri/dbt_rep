{{config(materialized='table')}}

select * from {{source('stg_2_target','patients')}}