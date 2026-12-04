# Panar Help

My helpbook and personal index of things, built with [Zensical](https://zensical.org)
and published to <https://panar85.github.io>.

## Setup

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
zensical serve
```

## Layout

| Path | What |
| --- | --- |
| `zensical.toml` | Site config and navigation |
| `docs/notes/` | Topic reference pages |
| `docs/blog/posts/` | Dated "today I learned" posts |
| `docs/tags.md` | Generated tag index |
| `.github/workflows/docs.yml` | Builds and deploys to GitHub Pages on push to `main` |

See [docs/about/writing.md](docs/about/writing.md) for how to add pages.
