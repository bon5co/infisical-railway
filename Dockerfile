# Infisical for Railway.
#
# Rolling inside the Infisical v0.167 line. Infisical is a 0.x project, so its minor is the
# breaking line (migrations and API changes land on a minor bump), and upstream publishes no
# `v0.167` tag, only `latest` and exact `v0.167.x`. The scheduled build in
# .github/workflows/publish.yml resolves the newest v0.167.x on Docker Hub, passes it as
# INFISICAL_TAG, and pushes ghcr.io/bon5co/infisical-railway:0.167 (and :latest). The default
# below names the line, not a tag that exists: build through CI, or pass the build arg.
# upstream: Infisical/infisical
ARG INFISICAL_TAG=v0.167
FROM infisical/infisical:${INFISICAL_TAG}

ARG INFISICAL_TAG
LABEL org.opencontainers.image.source="https://github.com/bon5co/infisical-railway" \
      io.bon5co.infisical.upstream-tag="${INFISICAL_TAG}"

# The wrapper exists to do three things a Railway template cannot express in
# variables:
#   1. seed the instance administrator BEFORE the public port opens, so the
#      unauthenticated /api/v1/admin/bootstrap route cannot be used by a
#      stranger to claim the secrets manager;
#   2. size the Node heap from the container's cgroup limit instead of the
#      2048 MB the upstream image bakes in;
#   3. turn product telemetry off by default.
ENV TELEMETRY_ENABLED=false \
    INFISICAL_ORG_NAME="Admin Org" \
    NODE_OPTIONS=""

COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint.sh
COPY bootstrap.mjs /usr/local/bin/bootstrap.mjs

USER root
RUN chmod +x /usr/local/bin/railway-entrypoint.sh
USER non-root-user

ENTRYPOINT ["/usr/local/bin/railway-entrypoint.sh"]
