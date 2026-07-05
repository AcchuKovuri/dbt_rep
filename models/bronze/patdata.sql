{{config(materialized='table')}}

select PATIENT_ID,PATIENT_NAME,CITY,({{concatdata('PATIENT_NAME','CITY')}}) 
as patientlocation from {{ref('patientdata')}}