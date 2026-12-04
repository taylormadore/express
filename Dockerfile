FROM registry.access.redhat.com/ubi10/ubi@sha256:63cb75cb0df7775e722843be050ed2cbd8dd8871d15dfd759b8c5014a42f62f0

WORKDIR /src
COPY . .

RUN dnf install -y \
    --setopt install_weak_deps=0 \
    --nodocs \
    nodejs \
    && dnf clean all

RUN .yarn/releases/yarn-4.14.1.cjs install
