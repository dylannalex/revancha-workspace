# 0001: A workspace repo plus one repo per service

**Status:** accepted, 2026-12-23

A workspace repo holds docs, cross-cutting decisions and `setup.sh`. Each service has its own repo with its own checks and deploy. There is no infra repo: the infrastructure of each service is its `wrangler.jsonc`.

**Consequence:** a change to the API contract needs two pull requests. The backend goes first and stays compatible with the published frontend.
