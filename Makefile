.PHONY: install test lint format clean docker

install:
	pip install -e .
	pip install -r requirements_tests.txt

test:
	pytest tests/ -v

lint:
	flake8 TTS/
	mypy TTS/

format:
	black TTS/ tests/
	isort TTS/ tests/

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
	rm -rf build/ dist/ *.egg-info/

docker:
	docker build -t tts:latest .

docker-run:
	docker-compose up tts

dev:
	docker-compose run --rm tts-dev