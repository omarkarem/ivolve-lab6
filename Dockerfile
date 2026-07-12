FROM python:3.12

RUN pip install flask

WORKDIR /app

COPY . .

EXPOSE 8080

CMD ["python", "app.py"]
