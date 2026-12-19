FROM ghcr.io/astral-sh/uv:0.13.15-python3.14-trixie-slim
WORKDIR /app
COPY pyproject.toml uv.lock ./
# crea venv al mateix moment que el build 
RUN uv sync --frozen --no-dev --no-install-project --no-cache
COPY . .
# uv executa comanda dins venv i no comprova ni instal.la res
ENV UV_NO_SYNC=1 
EXPOSE 8000
CMD ["uv", "run", "fastapi", "run"]
