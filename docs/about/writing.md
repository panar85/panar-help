# How to add a page

## Preview locally

```powershell
.\.venv\Scripts\Activate.ps1
zensical serve
```

Open <http://localhost:8000>. The page reloads when you save a file.

## Add a note

1. Create `docs/notes/<topic>.md`.
2. Add tags in the front matter:

    ```yaml
    ---
    tags:
      - git
    ---
    ```

3. Add it to `nav` in `zensical.toml` under **Notes**.

## Add a "today I learned" post

Create `docs/blog/posts/<slug>.md` with a date:

```yaml
---
date: 2026-12-04
categories:
  - Meta
tags:
  - topic
---
```

Posts don't need a `nav` entry.

## Publish

Commit and push to `main`. GitHub Actions builds and deploys the site.
