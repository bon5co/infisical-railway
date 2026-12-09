# infisical-railway

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/infisical-or-just-updated-secrets-manage?referralCode=Z1xivh&utm_medium=integration&utm_source=template&utm_campaign=generic)

**Deploy on Railway:** [Infisical template](https://railway.com/deploy/infisical-or-just-updated-secrets-manage?referralCode=Z1xivh&utm_medium=integration&utm_source=template&utm_campaign=generic)

Wrapper image for deploying [Infisical](https://github.com/Infisical/infisical) — the
open-source secrets manager — on [Railway](https://railway.com).

Rolling inside the Infisical v0.167 line (a 0.x project, so its minor is the breaking line): a weekly build resolves the newest upstream `v0.167.x` and pushes it as `:0.167`. The wrapper adds three things a Railway
template cannot express as variables:

1. **The instance administrator is seeded before the public port opens.** Upstream
   exposes `POST /api/v1/admin/bootstrap` with no authentication; it refuses only once
   the instance is already initialised, and the account it creates is a `superAdmin`
   with an organisation and an org-admin machine identity token. On a public URL that
   means the first stranger to call it owns the secrets manager. This image starts the
   server on loopback, bootstraps it, stops it, and only then binds `$PORT`.
2. **The Node heap is sized from the container's cgroup limit** instead of the 2048 MB
   the upstream image bakes into `NODE_OPTIONS`.
3. **Telemetry is off by default.**

The container refuses to start unless `INFISICAL_ADMIN_EMAIL` and
`INFISICAL_ADMIN_PASSWORD` are both set.

Image: `ghcr.io/bon5co/infisical-railway:0.167`
