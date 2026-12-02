# Multi-Container Flask + Redis App

A visit counter built with **Flask** and **Redis**, run as a multi-container application with **Docker Compose** and load balanced across multiple Flask instances by **nginx**.

Built for the CoderCo Containers Challenge, including all three bonus tasks.

![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-web%20app-000000?logo=flask&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-alpine-DC382D?logo=redis&logoColor=white)
![nginx](https://img.shields.io/badge/nginx-load%20balancer-009639?logo=nginx&logoColor=white)

---

## What it does

| Route | Behaviour |
|---|---|
| `/` | Displays a welcome message |
| `/count` | Increments a visit counter stored in Redis and displays it, along with the ID of the container that served the request |

---

## Architecture

```mermaid
flowchart LR
    U[Browser<br/>localhost:5002] --> N[nginx<br/>load balancer :80]
    N --> W1[web-1<br/>Flask :5002]
    N --> W2[web-2<br/>Flask :5002]
    N --> W3[web-3<br/>Flask :5002]
    W1 --> R[(Redis<br/>visit count)]
    W2 --> R
    W3 --> R
    R --- V[(redis_data<br/>volume)]
```

- **nginx** is the only service exposed to the host. It distributes requests across every `web` container.
- **Flask** containers are stateless. They hold no data themselves, so they can be scaled freely.
- **Redis** holds the shared counter. `INCR` is atomic, so the count stays correct even with several Flask instances writing at once.
- A **named volume** keeps Redis data safe when containers are removed.

---

## Project structure

```
counter-flask/
├── counter.py           # Flask application
├── Dockerfile           # Image for the Flask app
├── docker-compose.yml   # Defines web, nginx and redis services
├── nginx.conf           # Load balancer configuration
├── requirements.txt     # Pinned Python dependencies
└── .dockerignore        # Keeps junk and secrets out of the image
```

---

## Getting started

**Prerequisites:** Docker and Docker Compose.

```bash
git clone git@github.com:GuledAli30/My-DevOps-Journey.git
cd My-DevOps-Journey/Docker/counter-flask
docker compose up --build
```

Then open:

- Welcome page: http://localhost:5002
- Visit counter: http://localhost:5002/count

Stop everything with:

```bash
docker compose down
```

---

## Bonus tasks

### 1. Persistent storage for Redis

Redis data is stored in a named volume (`redis_data`) mounted at `/data`, and Redis runs with `--appendonly yes` so every write is logged to disk.

**Try it:**

```bash
docker compose up -d
# visit /count a few times and note the number
docker compose down          # do NOT add -v, that deletes the volume
docker compose up -d
# visit /count again: the count carries on
```

> `docker compose down -v` removes the volume and resets the counter.

![Persistence test](docs/images/persistence.png)

### 2. Environment variables

The Flask app reads its Redis connection details from the environment, with sensible defaults, and `docker-compose.yml` supplies them.

| Variable | Default | Purpose |
|---|---|---|
| `REDIS_HOST` | `redis` | Hostname of the Redis service |
| `REDIS_PORT` | `6379` | Port Redis listens on |

The same image can be pointed at a different Redis by changing the environment, with no rebuild needed.

### 3. Scaling with load balancing

Run several Flask instances and let nginx spread requests between them:

```bash
docker compose up -d --build --scale web=3
```

Now refresh `/count`. The number climbs and the `served by` ID rotates between the three containers:

```bash
for i in 1 2 3 4 5 6; do curl -s localhost:5002/count; echo; done
```

![Load balancing](docs/images/load-balancing.png)

> nginx resolves the `web` containers when it starts. If you change the scale on a running stack, run `docker compose restart nginx` so it picks up the new containers.

---

## Failure handling

If Redis goes down, `/count` returns a clear message with an HTTP **503** instead of crashing.

```bash
docker compose stop redis     # visit /count to see the 503 message
docker compose start redis    # back to normal
```

![Redis down](docs/images/redis-down.png)

---

## Design decisions

- **`build: .` instead of a prebuilt image** so anyone can clone the repo and run it with one command.
- **Healthcheck on Redis + `depends_on: condition: service_healthy`** so Flask only starts once Redis is actually ready, not just started.
- **Dependencies copied and installed before the app code** in the Dockerfile, so Docker's layer cache skips `pip install` when only `counter.py` changes.
- **Pinned dependency versions** in `requirements.txt` for reproducible builds.
- **`python:3.12-slim` and `nginx:alpine`** for smaller images and a supported Python version.
- **`PYTHONUNBUFFERED=1`** so logs show up immediately in `docker compose logs`.
- **Read-only nginx config mount** (`:ro`), following least privilege.
- **`.dockerignore`** so `.git`, caches and `.env` files never end up in the image.

---

## Troubleshooting

| Problem | Check |
|---|---|
| Page won't load but containers are running | Port mapping is `5002:80` in compose and `listen 80;` in `nginx.conf` |
| nginx exits with `host not found in upstream` | The `web` service isn't running, so check `docker compose logs web` |
| Count resets after restart | `down -v` was used, which deletes the volume |
| Same container ID every time | Check three `web` containers are running with `docker compose ps` |

---

## What I learned

- Containers are disposable, so state belongs outside them (Redis plus a volume).
- "Started" is not the same as "ready", which is why healthchecks and `depends_on` conditions matter.
- Keeping configuration in environment variables lets one image run in any environment.
- Docker's internal DNS lets services find each other by name (`web`, `redis`).
- Matching ports on both sides of a `host:container` mapping is the first thing to check when something is running but unreachable.
- Layer ordering in a Dockerfile has a real effect on build speed.

---

## Possible improvements

- Replace Flask's development server with **Gunicorn**
- Run the app container as a **non-root user**
- Add a healthcheck to the Flask service
- Use a **multi-stage build** to shrink the image further
- Add a CI pipeline (GitHub Actions) to build and test on every push
