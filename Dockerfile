FROM ghcr.io/astral-sh/uv:0.13.15-python3.14-trixie-slim
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project --no-cache 
COPY . .
ENV UV_NO_SYNC=1 
EXPOSE 8000
CMD ["uv", "run", "fastapi", "run"]
