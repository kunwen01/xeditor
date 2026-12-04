FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY server.py index.html runtimes.json diagram.json logo.png mix.md.png ./
COPY vendor ./vendor

RUN groupadd --gid 10001 xeditor \
    && useradd --create-home --uid 10001 --gid xeditor xeditor \
    && mkdir -p /workspace \
    && chown xeditor:xeditor /workspace

USER xeditor
WORKDIR /workspace

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/', timeout=2)"

ENTRYPOINT ["python", "/app/server.py"]
CMD ["--host", "0.0.0.0", "--port", "8000", "--no-browser"]
