FROM python:3.13@sha256:0676b6611b3b9e77d424442b9cc63ffffd808ac26819ad209c15f052a35def6d
WORKDIR /app
COPY ./requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --upgrade -r /app/requirements.txt
COPY . /app
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]