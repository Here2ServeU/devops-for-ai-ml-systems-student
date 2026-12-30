FROM python:3.13-alpine
WORKDIR /app
COPY answer.py train.py model.json receipt.json ./
USER 65534
HEALTHCHECK --interval=5s --timeout=3s CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health')"
CMD ["python", "answer.py"]
