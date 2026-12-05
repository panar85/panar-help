# Panar Help

My helpbook and personal index of things, built with [Zensical](https://zensical.org)
and published to <https://panar85.github.io/panar-help/>.

## Setup

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
zensical serve
```

## Run with Docker

As an alternative to the Python setup, you can run the preview in a container.
You need [Docker Desktop](https://www.docker.com/products/docker-desktop/), and it must be running.

```powershell
docker compose up --watch
```

Open <http://localhost:8000> and edit files as usual. Changes are copied into
the container and the site rebuilds:

| You change | What happens |
| --- | --- |
| `docs/` | Synced in; the site rebuilds |
| `zensical.toml` | Synced in; the server restarts |
| `requirements.txt` | The image is rebuilt |

Use `--watch`. A plain `docker compose up` serves the site but won't pick up
edits, because file changes in this folder (it lives in OneDrive) don't reach
the container through a normal mount. If you add another folder that affects
the site, such as `overrides/`, add a `sync` entry for it in `compose.yaml`.

Other commands:

```powershell
# Stop and remove the container
docker compose down

# Force a fresh image build
docker compose up --watch --build

# One-off production build; output lands in site/ on your machine
docker compose run --rm -v "${PWD}:/docs" docs zensical build --clean
```

The container is only for local preview. Deployment is unchanged: merging to
`main` runs the GitHub Pages workflow.

## Layout

| Path | What |
| --- | --- |
| `zensical.toml` | Site config and navigation |
| `docs/notes/` | Topic reference pages |
| `docs/blog/posts/` | Dated "today I learned" posts |
| `docs/tags.md` | Generated tag index |
| `Dockerfile`, `compose.yaml` | Local preview container (see above) |
| `.github/workflows/docs.yml` | Builds and deploys to GitHub Pages on push to `main` |

See [docs/about/writing.md](docs/about/writing.md) for how to add pages.
