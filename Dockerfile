FROM python:3.13-alpine
RUN adduser -D -h /app roboshop
WORKDIR /app
RUN apk add --no-cache gcc musl-dev linux-headers
USER roboshop
COPY payment.ini payment.py rabbitmq.py requirements.txt /app/
RUN pip3 install --no-cache-dir --user -r requirements.txt
ENTRYPOINT ["/app/.local/bin/uwsgi", "--ini", "payment.ini"]
