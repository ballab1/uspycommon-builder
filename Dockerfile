ARG FROM_BASE="${FROM_BASE:-${DOCKER_REGISTRY:-}docker.io/jenkins/inbound-agent:3396.ve02b_5cde31b_2-5-alpine-jdk25}"
ARG LANGUAGE="${LANGUAGE:-en_US.UTF-8}"
ARG USER="${USER:-builder}"
ARG WORK_DIR="${WORK_DIR:-/app}"
ARG USER_ID="${USER_ID:-1000}"
ARG GROUP="${GROUP:-users}"

FROM $FROM_BASE
ARG LANGUAGE
ARG USER
ARG WORK_DIR
ARG USER_ID
ARG GROUP

LABEL Maintainers="bobb@k8s.home"
LABEL Version="1.0"
LABEL Description="builder environment for python containers"

# Set the environments
ENV LANG=$LANGUAGE
ENV LANGUAGE=$LANGUAGE

WORKDIR /usr/src
COPY requirements.txt .

RUN apk update \
    && apk add --no-cache git jq libffi-dev gcc musl-dev librdkafka-dev \
    && adduser -h "$WORK_DIR" -s /bin/sh -G "$GROUP" -D -u "$USER_ID" builder \
    && pip install --upgrade pip \
    && python -m pip install --no-cache-dir -r requirements.txt \
    && export PATH=$PATH:$WORK_DIR

USER "$USER"
WORKDIR "$WORK_DIR"

CMD [ 'python' ]