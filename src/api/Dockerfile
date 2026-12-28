FROM python:3.11-slim

WORKDIR /app

# Install system CLI tools (jq for JSON log parsing)
RUN apt-get update \
    && apt-get install -y --no-install-recommends jq \
    && rm -rf /var/lib/apt/lists/*

# Copy and install main requirements
COPY src/api/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy and install test requirements
COPY test-requirements.txt .
RUN pip install --no-cache-dir -r test-requirements.txt

# Copy application code
COPY src/api/ .

# Copy tests directory
COPY tests/ ./tests/


EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
