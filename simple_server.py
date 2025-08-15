#!/usr/bin/env python3
from flask import Flask, request, jsonify
import os

app = Flask(__name__)

@app.route('/')
def home():
    return "TTS Server is running"

@app.route('/api/tts', methods=['POST'])
def tts():
    data = request.get_json()
    text = data.get('text', 'Hello World')
    return jsonify({"message": f"Would synthesize: {text}", "status": "success"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5002)