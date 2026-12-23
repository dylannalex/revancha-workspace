# 0005: The frontend runs on Cloudflare Pages

**Status:** accepted, 2026-12-23. Refines [0002](0002-cloudflare-stack.md) and [0003](0003-single-origin.md): the proxy is now a Pages Function.

The address should be just the product name, without paying for a domain yet.

- **Worker with static assets:** what Cloudflare recommends for new apps, but the address always carries the account subdomain: `revancha.<subdomain>.workers.dev`.
- **Cloudflare Pages (chosen):** free, and gives `revancha.pages.dev`. A Pages Function forwards `/api/*` to the backend. Requests count towards the same Workers quota.

**Consequence:** the project had to be created with `--force`, because Wrangler now sends new Pages projects to Workers. If we buy a domain, moving back to a Worker is a small change: one proxy file and `wrangler.jsonc`.
