# Podman Configuration for TTS

This directory includes Podman configurations as an alternative to Docker for running TTS.

## Quick Start

### Using the run script (Recommended)
```bash
# Start TTS server
./podman-run.sh server

# List available models
./podman-run.sh list

# Synthesize speech
./podman-run.sh synthesize "Hello World"

# Development environment
./podman-run.sh dev
```

### Using Podman Compose
```bash
# Start TTS server
podman-compose up tts-server

# List models
podman-compose run --rm tts-list

# Synthesize speech
podman-compose run --rm tts-synthesize

# Development environment
podman-compose run --rm tts-dev
```

### Manual Podman Commands
```bash
# Build image
podman build -t tts:latest .

# Run server
podman run --rm -p 5002:5002 -v ./output:/app/output:Z tts:latest tts-server --port 5002

# List models
podman run --rm tts:latest tts --list_models

# Synthesize speech
podman run --rm -v ./output:/app/output:Z tts:latest tts --text "Hello World" --model_name "tts_models/en/ljspeech/tacotron2-DCA" --out_path /app/output/speech.wav
```

## Notes

- The `:Z` flag is used for SELinux compatibility on systems that have it enabled
- Output files are saved to the `./output` directory
- The server runs on port 5002 by default