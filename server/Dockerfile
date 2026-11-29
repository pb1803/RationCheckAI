FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends tesseract-ocr tesseract-ocr-eng tesseract-ocr-hin tesseract-ocr-mar && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY server.py test_server.py ./
RUN useradd -m -u 10001 app
USER app
EXPOSE 8080
CMD ["python","server.py"]
