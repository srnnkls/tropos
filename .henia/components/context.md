---
form: leaf
doc: Lists the skill's slot providers and context commands as preloads.
attributes:
  slots:
    type: list
    of: slot
    doc: Slots whose providers the context lists.
body:
  kind: none
---
## Context

{% if slots -%}
::include{component="providers" slots="{{ slots | join(' ') }}"}

{% endif %}{% for command in context_commands %}{{ command.label }}:
!`{{ command.command }}`

{% endfor %}