FROM python:3.13-slim
WORKDIR /app
COPY . .
RUN python3 -m zipfile -e jeanful-publish.zip .
CMD ["python3", "server.py"]
