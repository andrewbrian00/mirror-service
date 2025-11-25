# Use an official Python runtime as a parent image
FROM python:3.11-slim

WORKDIR /app

COPY app/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

ENV PORT=4004
EXPOSE 4004

CMD ["gunicorn", "main:app", "-b", "0.0.0.0:4004", "--workers", "2"]