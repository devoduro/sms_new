# Bulk SMS reseller (BMS / mNotify + Speso)

A Laravel app that resells SMS credits. **One master BMS/mNotify account** sends every message; customers
register, buy credit bundles with **Mobile Money (Speso)**, and spend those credits on their own campaigns.
It started life as a school portal; the school code is gone (still in git history).

## Roles
- **Owner (admin)**: sends straight from the mNotify balance (no credits charged), manages customers, orders,
  bundles, sender IDs and settings, and can import the existing BMS account.
- **Customer**: registers, buys credits, has a private address book, templates, sender IDs and reports.

## How the money flows
1. Customer picks a bundle on *Buy Credits* and enters a MoMo number and network.
2. The app calls Speso `POST /collections` (the customer approves a prompt on their phone).
3. Credits are added when Speso confirms: via the signed webhook `POST /api/webhooks/speso`
   (`X-Speso-Signature` is verified, stale requests rejected) **or** the order page polling Speso
   `GET /collections/{order}` — whichever arrives first; credits are granted exactly once.
4. Sending takes 1 credit per SMS part up front; messages mNotify refuses are refunded; cancelling a scheduled
   campaign refunds it. Every change is in the credit ledger.

## Run it
```bash
php artisan migrate --seed        # tables, owner account, 3 example bundles
php artisan serve                 # http://127.0.0.1:8000
php artisan bms:import --history=30   # copy groups, contacts, templates, sender IDs, history from BMS
start-scheduler.bat               # only needed for scheduled sends
php artisan test
```
Owner login: `ADMIN_EMAIL` / `ADMIN_PASSWORD` from `.env` (default `admin@bulksms.test` / `ChangeMe123!`). Change it under *Profile*.

## Moving customers over from the old platform
All of these read a file or an API, change nothing on the old platform, and are safe to run again (`--dry-run` first).
```bash
php artisan users:import users.csv [--with-balances]        # accounts (+ one-time opening balance in credits)
php artisan senders:import --owners=owners.csv               # sender IDs from BMS, linked to their customers
php artisan contacts:import-pastech <folder-of-json>         # each customer's contacts and groups
```
Files with personal data belong in `storage/app/private/imports/` (git-ignored); never commit them.

## Going live
1. `.env`: set `MNOTIFY_API_KEY`, `SPESO_API_KEY`, `SPESO_WEBHOOK_SECRET`, and **`APP_URL` to your public https address**
   (Speso must be able to reach `APP_URL/api/webhooks/speso`).
2. *Admin > Credit Bundles*: set your real credits and prices (the seeded ones are examples).
3. *Admin > Settings*: switch **Sandbox → Live**. Sandbox sends nothing and simulates payments.
4. Run the scheduler (cron: `* * * * * php artisan schedule:run`).

## Keep in mind
- Keep your mNotify balance topped up: when it runs out, customers' messages fail (and are refunded).
- mNotify only delivers local numbers (Ghana, Senegal, Côte d'Ivoire) on the quick-SMS endpoint.
- `.env` holds secrets and is gitignored. Never commit it.
