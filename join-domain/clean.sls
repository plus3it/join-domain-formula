{%- if 'join-domain' in pillar %}

{%- set os_family = salt['grains.get']('os_family') %}

{%- if os_family == 'RedHat' %}

include:
  - join-domain.elx.clean

{%- endif %}
{%- endif %}
