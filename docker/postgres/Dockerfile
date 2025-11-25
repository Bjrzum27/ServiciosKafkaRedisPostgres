FROM postgres:16-alpine

RUN apk add --no-cache bash

COPY init /docker-entrypoint-initdb.d
