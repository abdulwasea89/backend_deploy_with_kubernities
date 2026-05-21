FROM python:3.13-alpine
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

WORKDIR /app

COPY pyproject.toml /app/
COPY uv.lock /app/
COPY README.md /app/

# FIX 1: Copy into a /app/src/ directory instead of flattening into /app/
COPY src/ /app/src/

RUN uv sync --no-dev --compile-bytecode

# FIX 2: Point to the correct nested path for fastapi
CMD ["uv", "run", "--no-dev", "fastapi", "run", "src/blazzer/main.py", "--port", "80" ]
