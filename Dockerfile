
FROM alpine:latest


RUN apk add --no-cache util-linux


WORKDIR /app
RUN mkdir -p /shared


COPY worker.sh /app/worker.sh


RUN chmod +x /app/worker.sh

ENTRYPOINT ["/app/worker.sh"]
