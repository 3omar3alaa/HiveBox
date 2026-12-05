FROM python:3.13@sha256:def32d6e9780cf554d693678b68fa7f93c44e667c053cc1332d6407cce4ea902
WORKDIR /app
COPY ./requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --upgrade -r /app/requirements.txt
COPY . /app
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]