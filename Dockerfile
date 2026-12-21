FROM python 3.11-slm
WORKDIR /app
COPY app.py
CMD ["python","app.py"]
