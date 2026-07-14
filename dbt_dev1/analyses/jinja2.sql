{% set apples = ["green", "red", "fuji"] %}

{% for item in apples %}
    {% if item != "red" %}
        {{ item }}
    {% endif %}
{% endfor %}