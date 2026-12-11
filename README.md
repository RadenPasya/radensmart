# Radensmart

Starter repository for a digital-commerce platform using Python, FastAPI, Telegram Bot, Supabase, and (later) Next.js.

This repository is a **development foundation**, not a finished shop. Payments, admin authorization, automated fulfillment, and the website are intentionally left for later phases.

## Architecture

- `backend/`: FastAPI HTTP API
- `telegram_bot/`: Telegram bot process
- `database/migrations/`: Supabase/PostgreSQL schema
- `deployment/`: Docker configuration for the API and bot
- Supabase: hosted PostgreSQL database
- Supplier: manual admin fulfillment; no supplier-bot scraping or unofficial integration

## Requirements

- Python 3.11+
- Git
- A Supabase project
- A Telegram bot token from BotFather (optional for API-only development)

## 1. Local setup (Windows PowerShell)

Open PowerShell in this repository root:

```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r backend/requirements.txt
Copy-Item .env.example .env
```

Edit `.env` and add your Supabase URL and service-role key. Keep `.env` private and never commit it.

Run the API:

```powershell
uvicorn app.main:app --app-dir backend --reload
```

Open:
- API: http://127.0.0.1:8000/
- Health: http://127.0.0.1:8000/health
- Swagger docs: http://127.0.0.1:8000/docs

The API can start without Supabase credentials. Database-backed routes will require them.

## 2. Run the Telegram bot

Set `TELEGRAM_BOT_TOKEN` in `.env`, then from the repository root:

```powershell
python -m telegram_bot.main
```

The starter bot currently provides `/start` and `/help`. It does not accept payments or deliver products yet.

## 3. Supabase database

In Supabase SQL Editor, run the migration:

`database/migrations/001_initial_schema.sql`

The schema enables Row Level Security (RLS) and does not add public access policies. Use the service-role key only on trusted server processes. Never put it in Next.js browser code or Telegram messages.

## 4. GitHub

```powershell
git init
git add .
git commit -m "chore: initialize Radensmart"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/radensmart.git
git push -u origin main
```

If you already cloned the empty repository, do not run `git init` or `git remote add` again. Just run `git add`, `git commit`, and `git push`.

## Important security notes

- Never commit `.env`, bot tokens, database passwords, or service-role keys.
- Keep Supabase service-role access on the backend only.
- Before accepting real payments, verify payment-provider webhook signatures server-side and make payment processing idempotent.
- Do not store supplier account passwords as plaintext. Prefer official vouchers/licenses and encrypted delivery data with tightly restricted access.
- Only resell products when the supplier and the product's terms explicitly permit resale.
- Back up the Supabase database and test restore procedures.

## Planned phases

1. Foundation (this repository)
2. Supabase integration and database repositories
3. Product catalog and admin controls
4. Order lifecycle and manual supplier fulfillment
5. QRIS payment gateway and verified webhooks
6. Telegram customer flows and admin workflow
7. Next.js website
8. Deployment, monitoring, backups, and security review
