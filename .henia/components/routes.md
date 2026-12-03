---
form: container
doc: Routes the skill's arguments.
attributes:
  ordered:
    type: boolean
    doc: Rows apply in order; the first match wins.
  protocol:
    type: boolean
    doc: Links the dispatch protocol.
body:
  kind: markdown
---
## Routes

{% if ordered %}Apply the first row that matches `$ARGUMENTS`:

{% endif %}::body
{% if protocol %}{% set protocol_path = "protocol.md" if name == "dispatch" else "../dispatch/protocol.md" %}
> **Protocol:** [{{ protocol_path }}]({{ protocol_path }})
{% endif %}
