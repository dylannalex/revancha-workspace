# 0002: Cloudflare Workers and D1

**Status:** accepted, 2026-12-23

The app must cost nothing until it has real users, and it will sit unused for days between game nights. Google Cloud was ruled out by the owner.

- **Cloudflare Workers + D1 (chosen):** free, no card, no pause for inactivity. Limits: 100,000 requests a day, 10 ms of CPU per request, 500 MB per database, 7 days of point-in-time restore. The paid plan starts at USD 5 a month.
- **Supabase:** more features included, but the free plan may pause a project after a week of low activity.

**Consequences:** the database is SQLite, so multi-statement writes use `batch`, which is atomic, instead of interactive transactions. Clients poll every 30 seconds while visible instead of holding connections open.
