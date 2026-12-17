FROM registry.access.redhat.com/ubi10/ubi@sha256:9eb2c13b59afb3323196fce465fdb9a5c36234f6de3cf3c687798f16fe995184

WORKDIR /src
COPY . .

RUN dnf install -y \
    --setopt install_weak_deps=0 \
    --nodocs \
    nodejs \
    && dnf clean all

RUN .yarn/releases/yarn-4.14.1.cjs install
