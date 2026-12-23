# Revancha Workspace

Orchestration repo. `revancha-backend` and `revancha-frontend` are separate git repos cloned here and gitignored. Read [docs/product.md](docs/product.md) before changing behaviour.

## Secrets: the rule that has no exceptions

**NEVER commit a secret or an environment variable value. Environment files are ALWAYS gitignored.** These repos are meant to be public.

- `.env`, `.env.*`, `.dev.vars` and `.dev.vars.*` never enter git, not even as examples. Document variable names in a README, without values.
- Production secrets live only in Cloudflare (`wrangler secret put`) and GitHub Actions secrets.
- `node scripts/check-secrets.mjs` runs in CI and before each commit. Never bypass it.
- If a secret is ever committed, revoke it first. Removing it from history is not enough.

## Conventions

- Code, commits and docs are in English. Interface copy is in neutral Spanish and lives only in `revancha-frontend/src/locales/es.json`.
- Every behaviour change comes with a test.
- Changes reach `main` through a pull request with green checks.
- Decisions that bind both repos get an ADR in `docs/adr/`.
