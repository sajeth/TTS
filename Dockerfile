FROM python:3.13.6-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    espeak \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install build dependencies
RUN pip install --upgrade pip

# Copy files
COPY pyproject.toml requirements.txt README.md ./
COPY TTS/ ./TTS/
COPY output/ /app/output/

# Install requirements then package
RUN pip install -r requirements.txt
RUN pip install -e .

EXPOSE 5002
CMD ["tts", "--help"]