FROM python:3.12-slim AS app

# Keep Python output unbuffered so container logs show up immediately.
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# System-level build deps for psycopg2 / cryptography wheels.
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        build-essential \
        libpq-dev \
 && rm -rf /var/lib/apt/lists/*

# Install Python deps FIRST for better layer caching.
COPY requirements.txt ./
RUN pip install --upgrade pip \
 && pip install -r requirements.txt

# Copy the rest of the project.
COPY . .

# Default command: launch the menu-driven CLI.
CMD ["python", "-m", "main"]