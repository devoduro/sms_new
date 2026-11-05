# Bulk SMS (mNotify)

A bulk SMS web app built on Laravel, sending through the [mNotify](https://developer.mnotify.com) API.
It started life as a school portal; the school code is gone (it is still in git history) and the old school
database is kept only as an **import source** for contacts.

## Features
- **Send SMS**: groups + pasted numbers, `{name}` / `{first_name}` / `{custom1}` personalisation, live
  GSM/Unicode counter, recipient + credit preview, scheduling
- **Excel / File SMS**: upload .xlsx/.xls/.csv, one personalised message per row
- **Contacts & groups**: add, edit, search, bulk actions, opt-out, CSV/Excel import, CSV export
- **Import school data**: parents/guardians, pupils, teachers, staff from the school database
- **Sender IDs**: request via API, check status, default sender
- **Templates**, **campaign reports** (per-recipient log, delivery refresh, retry failed, CSV export),
  **graphical report**, **scheduled** list
- **Sandbox mode** (default): simulates sending so nothing is sent and no credit is used

## Run it
```bash
php artisan migrate --seed        # creates tables + the admin user
php artisan serve                 # http://127.0.0.1:8000
start-scheduler.bat               # only needed for scheduled sends
php artisan test
```
Admin login comes from `ADMIN_EMAIL` / `ADMIN_PASSWORD` in `.env` (defaults `admin@bulksms.test` / `ChangeMe123!`) —
change the password under *Profile*.

## Going live
1. *Settings & API*: paste your mNotify API key, press **Check balance**.
2. *Sender IDs*: add an approved sender ID (or request a new one).
3. *Settings & API*: switch **Sandbox → Live**.

## Config (.env)
| Key | Purpose |
|---|---|
| `DB_DATABASE` | this app's database (`bulk_sms_db`) |
| `SCHOOL_DB_DATABASE` | school portal database to import from (read-only) |
| `MNOTIFY_API_KEY` | API key (can also be saved in Settings, which takes priority) |
