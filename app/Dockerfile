FROM python:3.14-slim

WORKDIR /code

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY ./app_facultad /code/app_facultad

CMD ["gunicorn", "-w", "4", "-k", "uvicorn.workers.UvicornWorker", "app_facultad.main:app", "--bind", "0.0.0.0:8000", "--forwarded-allow-ips=*"]
