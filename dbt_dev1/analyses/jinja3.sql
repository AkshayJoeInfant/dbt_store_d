{% set inc_flag = 1 %}
{% set last_load = 3 %}

{% set col_lis = ["sales_id","date_sk","gross_amount"] %}

select

{% for item in col_lis %}
    {{ item }}
    {% if not loop,last  %}, 
      
    {% endif %}
  
{% endfor %}

from
{{ ref('bronze_sales') }}

{% if inc_flag == 1 %}
    
    where date_sk > {{last_load}}
  
{% endif %}
