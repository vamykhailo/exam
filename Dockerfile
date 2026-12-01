FROM alpine:3.23

RUN apk add --no-cache python3

WORKDIR /app

COPY app.py .

CMD ["python3", "app.py"]