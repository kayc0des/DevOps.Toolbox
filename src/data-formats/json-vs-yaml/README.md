# JSON vs YAML

Both JSON and YAML are formats for representing structured data — objects, lists, strings, numbers, and booleans. They are used everywhere in DevOps: Kubernetes manifests, Docker Compose files, CI/CD pipelines, Ansible playbooks, and API configs are all written in one or the other.

The files in this folder represent the same DaVinci Resolve project in both formats, so you can see exactly how the two map to each other.

---

## Key Differences

| | JSON | YAML |
|---|---|---|
| Syntax | Braces `{}`, brackets `[]`, quotes `""` | Indentation and plain text |
| Readability | More verbose | More human-friendly |
| Comments | Not supported | Supported with `#` |
| Common use | APIs, config files, data exchange | Config files, manifests, pipelines |

---

## Indentation in YAML

YAML uses **indentation to represent nesting** — there are no braces or brackets. Every level of nesting is two spaces deeper than its parent. Getting this wrong will break the file.

```yaml
project:
  name: Weekend_Vlog        # nested under project
  resolution:
    width: 1920             # nested under resolution, which is nested under project
    height: 1080
```

The equivalent in JSON:

```json
{
  "project": {
    "name": "Weekend_Vlog",
    "resolution": {
      "width": 1920,
      "height": 1080
    }
  }
}
```

> Use spaces, never tabs. Most YAML parsers will reject tabs and throw a parse error.

---

## Lists in YAML

In JSON, lists use square brackets `[]` with items separated by commas.

```json
"clips": [
  { "id": "clip_001", "filename": "opening_shot.mp4" },
  { "id": "clip_002", "filename": "street_walk.mp4" }
]
```

In YAML, lists use a **dash `-`** to mark each item. The dash is indented to the same level as the key it belongs to, and the item's properties are indented under the dash.

```yaml
clips:
  - id: clip_001
    filename: opening_shot.mp4
  - id: clip_002
    filename: street_walk.mp4
```

Each `-` starts a new item in the list. The properties of that item sit indented below it at the same level as each other.

---

## Side-by-Side Example

From the files in this folder — the same `media_pool` block in both formats:

**JSON (`davinci.json`)**
```json
"media_pool": {
  "folders": [
    {
      "name": "Footage",
      "clips": [
        {
          "id": "clip_001",
          "filename": "opening_shot.mp4",
          "duration_seconds": 12.5,
          "type": "video"
        }
      ]
    }
  ]
}
```

**YAML (`davinci_resolve.yaml`)**
```yaml
media_pool:
  folders:
    - name: Footage
      clips:
        - id: clip_001
          filename: opening_shot.mp4
          duration_seconds: 12.5
          type: video
```

Same data — YAML is significantly less noisy to read and write.

---

## When to Use Which

- **JSON** — when talking to APIs, storing data in databases, or working with tools that expect JSON (most REST APIs).
- **YAML** — when writing config files that humans will read and edit regularly (Kubernetes, Docker Compose, GitHub Actions, Ansible).
