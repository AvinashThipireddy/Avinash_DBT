{% set apples = [
    "Red Delicious",
    "Granny Smith",
    "Fuji",
    "Gala",
    "Honeycrisp",
    "McIntosh",
    "Pink Lady",
    "Braeburn",
    "Cortland",
    "Empire",
    "Jazz"
]
%}

{% for apple in apples %}
{{ apple }}
{% endfor %}