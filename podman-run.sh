#!/bin/bash

# TTS Podman Run Configuration
# Usage: ./podman-run.sh [command]
# Commands: server, list, synthesize, dev

set -e

IMAGE_NAME="tts:latest"
CONTAINER_NAME="tts-container"

# Build image if it doesn't exist
if ! podman image exists $IMAGE_NAME; then
    echo "Building TTS image..."
    podman build -t $IMAGE_NAME .
fi

case "${1:-server}" in
    "server")
        echo "Starting TTS server on port 5002..."
        podman run --rm -it \
            --name $CONTAINER_NAME \
            -p 5002:5002 \
            -v ./output:/app/output:Z \
            $IMAGE_NAME \
            tts-server --port 5002
        ;;
    
    "list")
        echo "Listing available TTS models..."
        podman run --rm \
            --name $CONTAINER_NAME \
            $IMAGE_NAME \
            tts --list_models
        ;;
    
    "synthesize")
        TEXT="${2:-Hello World}"
        MODEL="${3:-tts_models/en/ljspeech/tacotron2-DCA}"
        OUTPUT="${4:-/app/output/speech.wav}"
        
        echo "Synthesizing speech: '$TEXT'"
        podman run --rm \
            --name $CONTAINER_NAME \
            -v ./output:/app/output:Z \
            $IMAGE_NAME \
            tts --text "$TEXT" --model_name "$MODEL" --out_path "$OUTPUT"
        ;;
    
    "dev")
        echo "Starting development container..."
        podman run --rm -it \
            --name $CONTAINER_NAME \
            -v .:/app:Z \
            -v ./output:/app/output:Z \
            $IMAGE_NAME \
            bash
        ;;
    
    *)
        echo "Usage: $0 [server|list|synthesize|dev]"
        echo ""
        echo "Commands:"
        echo "  server     - Start TTS server on port 5002"
        echo "  list       - List available TTS models"
        echo "  synthesize - Synthesize speech (usage: $0 synthesize 'text' [model] [output])"
        echo "  dev        - Start development container with bash"
        exit 1
        ;;
esac