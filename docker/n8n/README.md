# Self-hosted n8n template

Part of Phase 2 in `../../docs/INSTALL.md`. Read that first.

1. Copy `.env.example` to `.env` and set a generated `N8N_ENCRYPTION_KEY`
   (`openssl rand -hex 32`). Back the key up outside the server.
2. Start the service: `docker compose up -d`
3. Open n8n locally on the server at `http://127.0.0.1:5678` (use an SSH
   tunnel from your laptop), create the owner account, and store service
   credentials only inside n8n's own credential store.
4. Put a reverse proxy (Caddy or nginx) with HTTPS in front before using
   webhooks from the public internet, and set `WEBHOOK_URL` accordingly.
5. Build workflows as drafts, test them with test data, and let a human
   activate them. See the Operations role in `../../agents/operations/`.

Licence note: n8n is provided by its maker under the Sustainable Use License
(fair-code). This template is for your own internal use of your own instance.
