{% set configs = [

    {
        "table": "DBTCLOUD.DBT_SCHEMA.DOC1",
        "columns": "*",
        "alias": "doc1"
    },

    {
        "table": "DBTCLOUD.DBT_SCHEMA.PATIENTS",
        "columns": "*",
        "alias": "patients",
        "join_cond": "doc1.doctor_id = patients.doctor_id"
    }

] %}

SELECT

{% for config in configs %}
    {{ config['columns'] }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM

{% for config in configs %}

    {% if loop.first %}

        {{ config['table'] }} AS {{ config['alias'] }}

    {% else %}

        LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}
        ON {{ config['join_cond'] }}

    {% endif %}

{% endfor %}