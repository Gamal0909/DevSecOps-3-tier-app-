FROM python:3.11-slim

WORKDIR /app

RUN addgroup --system appgroup && adduser --system --no-create-home --ingroup appgroup appuser


COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py /app/app.py

USER appuser

EXPOSE 5000

CMD ["python", "/app/app.py"]
