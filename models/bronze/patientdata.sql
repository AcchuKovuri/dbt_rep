{{config(materialized='table',
        post_hook="Update {{this}} set City='Bnglr' where patient_id=1")}}

select * from {{source('stg_2_target','patients')}}