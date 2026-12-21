ARG FROM_BASE="${FROM_BASE:-${DOCKER_REGISTRY}docker.io/python:3.13.10-alpine3.21}"
FROM $FROM_BASE

LABEL Maintainers="bobb@k8s.home"
LABEL Version="1.0"
LABEL Description="builder environment for python containers"

# Set the environments
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US.UTF-8

ARG HOME_DIR=/app
ARG USER_ID=1000
ARG GROUP=users

WORKDIR /usr/src
COPY requirements.txt .

RUN apk update \
    && apk add --no-cache git jq libffi-dev gcc musl-dev librdkafka-dev \
    && adduser -h "$HOME_DIR" -s /bin/sh -G "$GROUP" -D -u "$USER_ID" builder \
    && pip install --upgrade pip \
    && python -m pip install --no-cache-dir -r requirements.txt \
    && export PATH=$PATH:$HOME_DIR

USER builder
WORKDIR "$HOME_DIR"

CMD [ 'python' ]