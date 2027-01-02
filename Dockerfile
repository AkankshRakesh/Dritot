FROM python:latest

COPY . .

RUN pip install -r requirements.txt

COPY . .

CMD ["python", "app.py"]