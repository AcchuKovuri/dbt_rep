{% snapshot patienthistory %}

{{
    config(
        target_schema='dbt_schema',
        strategy='check',
        unique_key='patient_id',
        check_cols=['patient_name']
    )
}}

SELECT *
FROM {{ ref('patientdata') }}

{% endsnapshot %}