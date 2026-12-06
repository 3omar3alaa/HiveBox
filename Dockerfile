FROM python:3.13@sha256:80f8a540be36b8fb1251fea043e42ce01539c45232e5d7b032d79f9b0dcb3efc
WORKDIR /app
COPY ./requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --upgrade -r /app/requirements.txt
COPY . /app
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]