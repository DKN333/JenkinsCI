FROM python:3.11-slim
WORKDIR /app
COPY pythonfile.py .
CMD ["python", "pythonfile.py"]

