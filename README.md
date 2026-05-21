# Blazzer

A FastAPI service backed by PostgreSQL, packaged with Docker and deployable to Kubernetes via Kustomize and the Bitnami PostgreSQL Helm chart. The application exposes a small Pokémon REST API as a reference implementation.

## Tech Stack

<p>
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg" alt="Python" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/fastapi/fastapi-original.svg" alt="FastAPI" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg" alt="PostgreSQL" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg" alt="Docker" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg" alt="Kubernetes" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/helm/helm-original.svg" alt="Helm" width="48" height="48" />
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linux/linux-original.svg" alt="Linux" width="48" height="48" />
</p>

- **Language:** Python 3.13
- **Framework:** FastAPI
- **ORM:** SQLModel
- **Database:** PostgreSQL 16
- **Package manager:** uv
- **Container runtime:** Docker
- **Orchestration:** Kubernetes (Kustomize + Helm)

## Project Structure

```
blazzer/
├── src/blazzer/         Application source (FastAPI app, models, routes)
├── deploy/              Kubernetes manifests and Helm values
├── Dockerfile           Container build definition
├── pyproject.toml       Project metadata and dependencies
└── uv.lock              Locked dependency graph
```

## Requirements

- Python 3.13 or newer
- [uv](https://docs.astral.sh/uv/) for dependency management
- Docker (for container builds)
- A Kubernetes cluster and `kubectl` (for cluster deployment)
- `kustomize` with Helm chart inflation enabled

## Configuration

The application reads PostgreSQL connection details from the following environment variables:

| Variable            | Description       |
| ------------------- | ----------------- |
| `POSTGRES_USER`     | Database username |
| `POSTGRES_PASSWORD` | Database password |
| `POSTGRES_HOST`     | Database host     |
| `POSTGRES_DB`       | Database name     |

## Running Locally

Install dependencies and start the development server:

```bash
uv sync
uv run fastapi dev src/blazzer/main.py
```

Run the production server locally:

```bash
uv run fastapi run src/blazzer/main.py --port 80
```

Interactive API documentation is available at `/docs` once the server is running.

## Running with Docker

Build the image:

```bash
docker build -t blazzer:latest .
```

Run the container, passing database credentials via environment variables:

```bash
docker run --rm -p 8080:80 \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_HOST=host.docker.internal \
  -e POSTGRES_DB=blazzer \
  blazzer:latest
```

## Deploying to Kubernetes

The `deploy/` directory contains a Kustomize overlay that provisions a namespace, the application Deployment and Service, and a PostgreSQL instance via the Bitnami Helm chart.

Build the image and apply the manifests:

```bash
docker build -t api:latest .

kubectl apply -k deploy --enable-helm
```

Inspect the rollout:

```bash
kubectl -n blazzer get pods
kubectl -n blazzer get svc
```

Port-forward the service for local access:

```bash
kubectl -n blazzer port-forward svc/api-service 8080:80
```

Tear down the deployment:

```bash
kubectl delete -k deploy --enable-helm
```

## API Endpoints

| Method | Path            | Description              |
| ------ | --------------- | ------------------------ |
| GET    | `/pokemon/`     | List all Pokémon         |
| POST   | `/pokemon/`     | Create a Pokémon         |
| GET    | `/pokemon/{id}` | Retrieve a Pokémon by ID |
| DELETE | `/pokemon/{id}` | Delete a Pokémon by ID   |

## License

This project is provided as-is for learning and reference purposes.
