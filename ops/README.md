# Keeping the live demo online

Oracle Always Free Autonomous Databases are stopped automatically after **7 days of inactivity**. This repository includes a GitHub Actions workflow that prevents that, so the demo link keeps working without manual intervention.

## What Oracle counts as activity

From Oracle's Always Free documentation:

> After being inactive for 7 days, the database will be stopped automatically, preserving its stored data. Inactivity measurements leading up to 7 days are based on database connections and CPU usage. Successfully making a SQL*Net or HTTPS connection and running SQL commands on your database resets these measurements to zero.

A plain network ping, or an HTTP request that never touches the database, is not enough. The request must run SQL.

## How the heartbeat works

`.github/workflows/keep-alive.yml` runs every day at 03:17 UTC (08:47 IST) and can also be started manually:

1. It requests the public APEX login page: `/ords/r/p2p/pim/login`.
2. APEX renders the page by running SQL against the `WKSP_P2P` schema, which resets Oracle's inactivity timer.
3. It retries three times if the page is slow.
4. Once a week it commits `ops/last-heartbeat.txt`. This keeps the repository active, because GitHub automatically disables scheduled workflows in public repositories after 60 days without repository activity.
5. If the page does not load, the workflow fails and GitHub emails the repository owner.
6. If GitHub ever disables the schedule for repository inactivity, the Actions tab shows it and GitHub sends an email. Click **Enable workflow**. The weekly commit is designed to prevent this.

No database password, wallet, or API key is stored in the repository or in GitHub Secrets. The heartbeat uses the same public login page that visitors use.

## If the workflow fails

1. Open the [OCI Console](https://cloud.oracle.com) → **Oracle AI Database** → **Autonomous Database**.
2. Select **P2P-DB** and click **Start**.
3. Wait about 5 minutes for APEX and ORDS to finish starting.
4. Re-run the workflow from the **Actions** tab (**Keep ADB demo alive** → **Run workflow**), or just open the demo URL.

A stopped database keeps its data. Do not leave it stopped for long: Oracle may reclaim an Always Free database after **90 days** cumulative in the stopped state. Starting it resets that counter.

## WhatsApp alerts (optional)

The workflow can send a WhatsApp message when the heartbeat fails. It uses the free [CallMeBot](https://www.callmebot.com/blog/free-api-whatsapp-messages/) personal API; no paid service is needed.

1. Open the CallMeBot WhatsApp page on your phone. It currently says the bot is full, so the activation number may be hidden; check back if no number is shown.
2. Save the displayed number as a contact, then send it this exact message on WhatsApp: `I allow callmebot to send me messages`.
3. The bot replies with your personal API key.
4. In GitHub: **Settings → Secrets and variables → Actions → New repository secret**:
   - `WHATSAPP_PHONE` — your number with country code, for example `+919876543210`.
   - `CALLMEBOT_APIKEY` — the key from the bot.
5. Test it: **Actions → Keep ADB demo alive → Run workflow**, tick **Send a test WhatsApp message**, and run.

If CallMeBot activation stays closed, the free alternatives are:

- **Telegram bot** — free and immediate, but not WhatsApp. It can be added to this workflow.
- **Meta WhatsApp Cloud API test number** — official and free for up to 5 verified recipients, but it needs a Meta developer app, a permanent token, and an approved template for business-initiated messages.
- **GitHub email** — GitHub already emails the repository owner when a scheduled run fails.

Do not commit your phone number or API key. They belong in GitHub Secrets only.

## Backup heartbeat (optional)

GitHub Actions is reliable, but you can add a second independent check for free with [cron-job.org](https://cron-job.org) or [UptimeRobot](https://uptimerobot.com): create a monitor that requests the same login URL once a day and alerts you if it is not HTTP 200. This is optional; one successful request per week is enough to prevent the 7-day stop.

## Why not a database job?

An APEX Automation or `DBMS_SCHEDULER` job runs *inside* the database. It cannot restart a database that is already stopped, and it gives no early warning when the app is unreachable. The heartbeat must come from outside the database.
