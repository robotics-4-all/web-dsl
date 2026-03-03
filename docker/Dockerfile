FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends git && \
    rm -rf /var/lib/apt/lists/*

COPY . /app/web-dsl
RUN pip install --no-cache-dir /app/web-dsl

RUN pip install --no-cache-dir \
    "tx-lsp[api] @ git+https://github.com/robotics-4-all/tx-lsp.git"

COPY docker/entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

EXPOSE 2087 8080

ENV TX_LSP_API_PORT=8080 \
    TX_LSP_LSP_PORT=2087 \
    TX_LSP_HOST=0.0.0.0 \
    TX_LSP_LOG_LEVEL=INFO

ENTRYPOINT ["/app/entrypoint.sh"]
