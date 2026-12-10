FROM python:3.13-slim
WORKDIR /app
COPY . .
RUN python3 -c "import glob, zipfile; zipfile.ZipFile(sorted(glob.glob('jeanful-publish*.zip'))[-1]).extractall('.')"
CMD ["python3", "server.py"]
