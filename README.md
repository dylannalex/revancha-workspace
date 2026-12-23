# Revancha Workspace

Orchestration repo for Revancha, a multi-user web app that tracks board game results among friends. The code lives in two sibling repos cloned into this folder:

| Repo | What it holds |
| --- | --- |
| `revancha-backend` | API on Cloudflare Workers (Hono, Drizzle, D1, Better Auth) |
| `revancha-frontend` | Installable web app (React, Vite, Tailwind) and the Worker that serves it |

- [docs/product.md](docs/product.md): what the product does and the rules it follows
- [docs/adr/](docs/adr/README.md): decisions that bind more than one repo
- [docs/go-live.md](docs/go-live.md): the accounts and steps needed to publish it

## Getting started

```bash
./setup.sh
```

It clones whatever is missing, installs dependencies and creates the local, gitignored environment file. Then, in two terminals:

```bash
npm --prefix revancha-backend run dev
```

```bash
npm --prefix revancha-frontend run dev
```

Open http://localhost:5173. Local development has a name-only sign-in, so no Google credential is needed.
