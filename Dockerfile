FROM registry.access.redhat.com/ubi10/ubi@sha256:ded6adfa7b51d83bb97f5584dca763f72f4a9c3aa2fb3a210f17c3195159ad07

WORKDIR /src
COPY . .

RUN dnf install -y \
    --setopt install_weak_deps=0 \
    --nodocs \
    nodejs \
    && dnf clean all

RUN .yarn/releases/yarn-4.14.1.cjs install
