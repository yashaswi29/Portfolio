FROM python:3.13-slim

WORKDIR /app

# Run as a non-root user.
RUN useradd --create-home --uid 10001 appuser

COPY pyproject.toml .
COPY app ./app

RUN pip install --no-cache-dir . \
    && mkdir -p data \
    && chown -R appuser:appuser /app

USER appuser

EXPOSE 7001

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "7001"]
