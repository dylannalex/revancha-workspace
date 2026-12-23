# 0003: The frontend Worker proxies the API

**Status:** accepted, 2026-12-23

`workers.dev` subdomains count as different sites, so a session cookie set by the backend would be third-party to the frontend and blocked by Safari. The frontend Worker serves the static files and forwards `/api/*` to the backend through a service binding. Vite does the same locally.

**Consequence:** the browser sees one origin, no CORS is configured, and the backend rejects writes from any other origin.
