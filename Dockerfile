FROM ruby:3.4-alpine
ENV LANG ja_JP.UTF-8
ENV PAGER busybox less

RUN apk update && \
    apk upgrade && \
    apk add --update\
    bash \
    build-base \
    curl-dev \
    git \
    iproute2 \
    libxml2-dev \
    libxslt-dev \
    linux-headers \
    mysql-dev \
    openssh \
    ruby-dev \
    tzdata \
    yaml \
    yaml-dev \
    zlib-dev

# Install the latest version unless BUCKY_VERSION is given
ARG BUCKY_VERSION
RUN gem install bucky-core ${BUCKY_VERSION:+--version "$BUCKY_VERSION"}

WORKDIR /app
RUN chown -R nobody:nobody /app
USER nobody
