FROM ghcr.io/astral-sh/uv:python3.14-trixie-slim
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev 
COPY . .
EXPOSE 8000
CMD ["uv", "run", "fastapi", "run"]