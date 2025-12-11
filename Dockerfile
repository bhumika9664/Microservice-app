# Build Stage
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip wheel --no-cache-dir --wheel-dir /wheels -r requirements.txt

# Runtime Stage
FROM python:3.11-slim
RUN useradd -m myuser
WORKDIR /app
COPY --from=builder /wheels /wheels
COPY requirements.txt .
RUN pip install --no-cache /wheels/*
COPY app ./app
USER myuser
HEALTHCHECK CMD curl --fail http://localhost:5000/health || exit 1
EXPOSE 5000
CMD ["python", "app/app.py"]

