# Go live

Everything runs locally without accounts. Publishing needs the steps below, in order. None of them asks for a card on the free plans.

1. **GitHub (done):** create `revancha-workspace`, `revancha-backend` and `revancha-frontend` as public repos and push. Protect `main` with the `checks` job.
2. **Cloudflare (done):** the D1 database `revancha` and the Pages project `revancha` exist. To recreate them: `npx wrangler login`, then `npx wrangler d1 create revancha` and put the `database_id` in the backend's `wrangler.jsonc` (an identifier, not a secret), then `npx wrangler pages project create revancha --production-branch main --force` from an empty folder.
3. **Google sign-in:** in the Google Cloud console create a project, configure the consent screen with only the basic scopes, and create an OAuth client of type "Web application". Authorized redirect URI: `https://revancha.pages.dev/api/auth/callback/google`. Nothing is hosted there.
4. **Backend secrets:** with `npx wrangler secret put <NAME>`, set `BETTER_AUTH_SECRET` (output of `openssl rand -base64 32`), `BETTER_AUTH_URL` (`https://revancha.pages.dev`), `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET`. Never set `DEV_LOGIN` in production.
5. **Deploys:** in both GitHub repos add the secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`, and the variable `DEPLOY_ENABLED` with the value `true`. Merging to `main` then publishes. Deploy the backend first: the frontend is bound to it.
