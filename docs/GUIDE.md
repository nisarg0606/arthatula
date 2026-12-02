# Arthatula — the guide

Arthatula is a private money app for your phone and computer: log what
you spend, see where it went, keep a budget, and plan the months ahead.
Your copy runs on your own free Cloudflare account, so your numbers are
yours alone.

- [1. Get your own copy (5 minutes)](#1-get-your-own-copy-5-minutes)
- [2. Put it on your phone](#2-put-it-on-your-phone)
- [3. Your first ten minutes](#3-your-first-ten-minutes)
- [4. Finding your way around](#4-finding-your-way-around)
- [5. Turn on the AI (Gemini, Grok or others)](#5-turn-on-the-ai-gemini-grok-or-others)
- [6. Let your AI agent manage it (MCP)](#6-let-your-ai-agent-manage-it-mcp)
- [7. Getting updates](#7-getting-updates)
- [8. Getting your bank transactions in](#8-getting-your-bank-transactions-in)
- [9. Privacy and safety](#9-privacy-and-safety)
- [10. Help, something's wrong](#10-help-somethings-wrong)

---

## 1. Get your own copy (5 minutes)

You need a free [Cloudflare](https://dash.cloudflare.com/sign-up) account
and a free [GitHub](https://github.com/signup) account. No credit card.

▶️ **Prefer to watch?** The [1-minute setup video](setup-video.mp4) shows
every step below.

Use the button below, not GitHub's **Fork**: only a copy made with the
button keeps itself up to date (section 7).

1. Click **Deploy to Cloudflare**:

   [![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/nisarg0606/arthatula)

2. Sign in to Cloudflare and connect GitHub when asked. Cloudflare copies
   the project into your GitHub account.
3. It asks for **SETUP_SECRET**. Make up a long phrase (for example
   `purple-otter-wears-a-tiny-hat`) and **write it down** — you need it
   once, in step 5.
4. Leave everything else as it is and press **Deploy**. Cloudflare builds
   your app and creates its database. This takes a minute or two.
5. Open your app's address (it looks like
   `https://arthatula.<your-name>.workers.dev`). Enter the setup secret,
   then choose your **access code** — the password for your app, at
   least 12 characters. Each device stays signed in for 90 days.

That's it. Keep your access code in your password manager. If you forget
it, the setup secret lets you choose a new one (section 10).

**What your copy gets.** Only the app itself. It starts with an empty
database: none of the original's data, settings, keys, bank connections
or devices come with it, and nobody else (including whoever shared the
app with you) can see what you put in. If Cloudflare offers to make the
new GitHub repository private, either choice works; updates arrive the
same way.

**From then on it updates itself** once a day (section 7). You don't
have to do anything.

## 2. Put it on your phone

It works in any browser, but it feels like a real app from the Home Screen.

- **iPhone (Safari):** open your app → tap **Share** → **Add to Home
  Screen** → **Add**. Open it from the new icon; it runs full screen.
- **iPhone (Chrome):** tap **⋯** → **Add to Home Screen**.
- **Android (Chrome):** tap **⋮** → **Add to Home screen** (or
  **Install app**).

Sign in once on each device with your access code.

## 3. Your first ten minutes

**Try it with sample data first.** On a brand-new copy, Home offers
**Explore with sample data**: a few months of made-up accounts, spending,
budgets and investments to click around in (the classic tabs stay empty).
A banner on every screen has **Clear sample data**, which removes only the
sample rows — anything you added yourself stays.

**Getting started checklist.** Once you start for real (tap **Start
fresh**, or clear the sample data and add something), Home shows a short
checklist. Tap a step to jump to the right place; each one ticks itself
when it's done:

- **Set your starting balance**
- **Log your first expense**
- **Set a budget**
- **Turn on AI (optional)** — see section 5
- **Add the app to your Home Screen** — ticks itself the first time you
  open the app from the icon, or tap **I've added it**

It goes away when every step is done, or tap **Hide this for good**.
The steps below are the same thing in more detail.

1. **Tell it where you're starting.** Home → scroll to **Plan settings**
   at the bottom → enter today's balance in **Starting balance**. The app
   counts everything from today on top of it.
2. **Log something you spent today.** Tap the big **＋** in the middle
   of the tab bar, type what it was (for example "Coffee") and the amount,
   and tap **Add expense**. The category fills itself in.
3. **Set a budget.** Open **Budget**, pick a category, and type how much
   you want to spend on it each month.
4. **Look at Home.** "This month" shows what you've spent so far, what's
   left after bills, and whether each category is on pace.

## 4. Finding your way around

On a phone the bar at the bottom has the things you use most:

| Tab | What it's for |
|---|---|
| **Home** | Your overview: net worth, this month at a glance, alerts, the evening market recap, pace, charts and trends. You choose which cards show. |
| **Activity** | Every transaction. Search, filter, fix categories, and mark things reviewed. |
| **＋** | Add an expense. |
| **Budget** | How much you planned per category each month and how much is left. |
| **More** | Everything else (below). |

**More** opens a sheet with every section:

- **Accounts** — your bank and card accounts and their balances.
- **Cash flow** — money in vs out, month by month.
- **Recurring** — bills and subscriptions, and what's coming up.
- **Investments** — your brokerage and retirement accounts' value over
  time (from the daily balances your sync records), with an S&P 500 line to
  compare, and the evening **Market today** recap (see below).
- **Goals** — things you're saving for.
- **Splitwise** — your balances with friends (needs a Splitwise key in **Settings → Advanced**).
- **Settings** — split in two:
  - **Basics** (always shown): the AI assistant (with step-by-step help to
    get a free Gemini key), your access code and signed-in devices,
    categories, market data and export.
  - **Advanced** (tap to open; it stays open or shut the way you left it):
    connecting an AI app (MCP), bank sync pairing, rules, merchant rules,
    Splitwise and the **Data check** (which compares the classic and new
    screens). You don't need any of it for everyday use.
- **Month editor**, **Daily expenses**, **Cards**, **Bank** — the classic
  screens (on a computer, under **More** at the end of the tab bar): plan each month line by line, the daily expense log, credit-card
  statement cycles, and synced bank data.

Tips:

- **Upcoming**: anything dated after today (a scheduled payment, a card
  bill logged on its due date) sits in its own **Upcoming** box at the top
  of Activity and Daily expenses, soonest first. It counts toward nothing
  (spending, budgets, reports) until its day comes.
- **Card bills aren't spending**: a purchase on a card counts once, on the
  day you made it. The bill that pays for it is not counted again. The real
  payment from your bank is a "Credit card payment" transfer, and a bill you
  log yourself under **One-off** is shown but marked "not counted".
- Tap a category on Home to see exactly what it counted.
- **Heads up** on Home flags categories over budget and unusually big
  expenses from the last week.
- **Customize** (top of Home) picks which cards Home shows and their order.
  It's saved to your account, so every device gets the same layout.
  **Reset to default** brings everything back.
- The badges at the top: **Saved** means your data is safe online and
  follows you to every device; **This browser only** means the app can't
  reach its server right now (see section 10). **AI off · sorting by
  keywords** means no AI key is set, so expenses are sorted by simple
  keyword matching.
- In Budget, **Roll over** carries what's left (or what you overspent) in
  a category into next month's budget for it. Tap **What's "Roll over"?**
  at the bottom of Budget for a reminder.
- In Budget, the **avg $…** chip is what you spent on average over the last
  three months. Tap it to plan that much.
- Give a category an emoji in **Settings → Categories** (tap the category).
- In lists, tap a row to edit it.
- The ◐ button at the top switches light and dark mode.
- The **eye** button next to it hides every amount (they show as `$•••`)
  so you can show the app to someone. Merchants, categories, dates and the
  shape of the charts stay visible. Tap it again to bring the numbers back;
  each device remembers its own setting.

### Market today (evening recap)

Every weekday after the US market closes, the app writes a short recap:
how the S&P 500, Nasdaq and Dow moved and what the day's headlines say
drove it. It shows on **Home** and **Investments**.

1. Get a free key at <https://finnhub.io/register> (copy it from the
   dashboard).
2. In your app: **Settings → Market data** → paste it → **Save key**.

The recap is written by your AI provider when one is set (only market
numbers and headlines are sent to it, never your balances); without one
you get a plain one-line version. It appears the first time you open the
app after 4:10 pm New York time. It's its own card on Home, so you can
hide or move it with **Customize**.

### Investments: connecting your brokerage

The **Investments** screen draws from the daily balances of your
investment accounts, so it fills in by itself once an account is there:

- **With bank sync (section 8):** link your brokerage (for example
  Robinhood, Fidelity or Vanguard) in Plaid the same way as your bank. If
  Plaid supports it (check your Plaid dashboard's institution list), its
  balance arrives every night and the graph grows day by day.
- **Without sync:** **Accounts → + Add account**, type **Investments**, and
  update its balance now and then. Each update adds a point to the graph.

The dashed **S&P 500** line compares your growth with the market from the
same starting value; it uses the Market today recaps, so it appears once
a few have been saved.

**Holdings** lists each stock, fund and cash position with its shares,
latest price, value and gain or loss against what you paid. They come
from the bank sync when it sends Plaid's investment holdings (needs
Plaid's Investments product on your Plaid account); a manual account
shows its balance only. Prices are the latest close your brokerage
reports, so they update once a day.

Don't use unofficial "Robinhood API" tools: they need your password and
break Robinhood's terms.

## 5. Turn on the AI (Gemini, Grok or others)

The AI sorts expenses into categories, answers questions in **Ask about
your budget** ("Can I afford $400 in January?"), and pre-checks bank
payments for you. Without it, the app sorts by keywords — everything
still works.

Pick one provider:

### Google Gemini (has a free tier)

1. Go to <https://aistudio.google.com/apikey> and sign in with Google.
2. Click **Create API key** and copy it.
3. In your app: **More → Settings → AI assistant**. Provider: **Google
   Gemini**. Paste the key and tap **Save**.

### xAI Grok

1. Go to <https://console.x.ai> and sign in.
2. Open **API Keys** → **Create API key**, and copy it. (xAI bills per
   use; add a little credit first.)
3. In your app: **More → Settings → AI assistant**. Provider: **xAI
   Grok**. Paste the key and tap **Save**. The model box can stay empty
   (it uses a fast, low-cost Grok model).

### OpenAI, OpenRouter, Groq, or another OpenAI-compatible service

1. Create an API key with the service.
2. In your app: **More → Settings → AI assistant**. Provider:
   **OpenAI-compatible**.
3. Fill in:
   - **API key** — your key.
   - **Model** — the model's name, e.g. `gpt-5-mini` (OpenAI) or
     `openai/gpt-5-mini` (OpenRouter).
   - **API base URL** — leave empty for OpenAI. For OpenRouter use
     `https://openrouter.ai/api/v1`; for Groq `https://api.groq.com/openai/v1`.
4. Tap **Save**.

The top of the app shows **✦ Grok: on** (or Gemini, or AI) when it's
working. Your key is stored only on your server and never shown again;
only its last four characters appear.

## 6. Let your AI agent manage it (MCP)

Your app is also an **MCP server**, so an AI agent you already use can
read your budget and add, change or delete expenses for you ("I spent
$18 on lunch", "what did I spend on groceries last month?", "how is my
food budget doing?").

**Step 1 — make a key for your agent.** In your app: **More → Settings →
Advanced → Connect an AI app (MCP) → Create MCP token**. It shows three things
once: the **address** (`https://<your-app>/api/mcp`), the **token**, and
a ready-made **config**. Copy them now; the token isn't shown again.

The token can only use the MCP tools: it can't open the app, change
settings or your access code. It appears in your sessions list with an
**MCP** badge — tap **Revoke** there to cut it off any time.

**Step 2 — connect your agent:**

- **Claude Code** — in a terminal:

  ```
  claude mcp add --transport http arthatula https://<your-app>/api/mcp --header "Authorization: Bearer <token>"
  ```

- **Cursor** — paste the config the app showed you into `.cursor/mcp.json`
  (or Cursor Settings → MCP → Add).
- **Claude Desktop** — its settings file only starts programs on your
  computer, so it reaches your app through a small bridge (needs
  [Node.js](https://nodejs.org)). Claude Desktop → Settings → Developer →
  **Edit Config**, add this, then restart Claude Desktop:

  ```json
  { "mcpServers": { "arthatula": {
    "command": "npx",
    "args": ["-y", "mcp-remote", "https://<your-app>/api/mcp", "--header", "Authorization:${ARTHATULA_AUTH}"],
    "env": { "ARTHATULA_AUTH": "Bearer <token>" }
  } } }
  ```

- **Grok, Muse, or any other agent** — look for "add an MCP server" (it
  may be called a connector or tool). Choose **Streamable HTTP**, enter
  the address, and add a header `Authorization` with the value
  `Bearer <token>`. If your agent can only connect with a sign-in button
  (OAuth) and has no way to add a header, it can't connect yet.

To check Claude Code can reach it, run `claude mcp list`: your app should
say **✔ Connected**. Start a new Claude Code session to use it.

**Step 3 — try it.** Ask your agent: "Using Arthatula, how much have I
spent this month?" It should list what it found. Anything it adds shows
up in the app right away.

## 7. Getting updates

Your copy updates itself. Once a day, a small job in your copy on GitHub
(**Actions → Update from the original**) brings in what's new in
Arthatula and saves it to your copy. Cloudflare then redeploys your app
within a couple of minutes. Your data isn't touched, and the app adds any
new tables it needs by itself.

To see that it works: in your copy on GitHub, open **Actions → Update
from the original**. Each day's run is listed; a green tick means your
copy is current (on days with nothing new, the run just says so). A new
commit named *Update from the original Arthatula* appears whenever it
brought something in.

- **Update right now:** open your copy on GitHub (Cloudflare created it
  in your account in step 1), go to **Actions → Update from the
  original** and press **Run workflow**.
- **Turn automatic updates off:** in your copy go to **Settings →
  Secrets and variables → Actions → Variables → New repository
  variable**. Name it `AUTO_UPDATE` and set it to `false`. **Run
  workflow** still updates when you ask. Delete the variable to turn
  updates back on.
- **Workflow files (optional):** GitHub doesn't let the update change
  the files in `.github/workflows/`. When those change, everything else
  still updates and an issue in your copy lists the files left behind.
  To have them updated too, create a
  [fine-grained token](https://github.com/settings/personal-access-tokens/new)
  for just your Arthatula repository with **Contents** and **Workflows**
  set to *Read and write*. Add it under **Settings → Secrets and
  variables → Actions → Secrets** as `UPSTREAM_SYNC_TOKEN`.
- **If an update clashes with your own changes:** nothing changes and
  your app keeps working. An issue named *"Update: your changes clash
  with the original's"* lists the files. Make those files match the
  original's again, then press **Run workflow**. Once it has updated,
  add your own change back.
- **Made your copy before automatic updates existed?** Add these two
  files to your copy unchanged:
  [`.github/workflows/upstream-sync.yml`](https://github.com/nisarg0606/arthatula/blob/main/.github/workflows/upstream-sync.yml)
  and
  [`.github/upstream-sync.sh`](https://github.com/nisarg0606/arthatula/blob/main/.github/upstream-sync.sh).

Your copy isn't a GitHub "fork", so GitHub won't show a **Sync fork**
button; the daily job does that work instead. GitHub pauses daily jobs
in a repository nobody has touched for 60 days. If that happens, the
**Actions** tab shows a button to turn it back on.

## 8. Getting your bank transactions in

You don't have to type every expense. Pick whichever of these suits
you, or use more than one: Arthatula skips a transaction it already has.

**Import a statement (any bank, any country, free).** On your bank's
website or app, download a statement as **CSV** (some banks call it
"Excel" or "spreadsheet"). In Arthatula, open **Transactions → Import
from your bank (CSV)**, pick the file, and choose the account it belongs
to (or name a new one). Arthatula works out the columns itself — date,
description, amount or separate debit / credit columns, Dr / Cr, balance
— for US banks and Indian ones (HDFC, ICICI, SBI, Axis, Kotak and
others), and shows the first few rows so you can check. If a column
looks wrong, change it there. For dates like 03/04/2026, say whether the
day or the month comes first. If a credit card file shows spending as
positive numbers, tick the box that says so.

After the import you see what happened: how many were added, how many
were already there (the same date, amount and a similar name — so
importing overlapping statements is safe), how many your rules filed,
and how many wait on **To review**. With the AI on (section 5), it
checks those first, the next time you open the app.

A row tagged `pending-placeholder` (a stand-in an assistant adds while a
card charge is still pending) doesn't count in the reports or the
Dashboard. When the posted charge arrives (same card, same amount, a
similar name, within a few days), it comes in as a normal row, takes the
placeholder's category, and the placeholder is hidden with a "Settled"
note, so the charge counts once.

**Connect your bank with SimpleFIN (US banks, about $15 a year).**
[SimpleFIN Bridge](https://beta-bridge.simplefin.org/) links US (and
some Canadian) banks and cards without a computer left on. It doesn't
cover banks in India or elsewhere — use CSV import for those.

1. Make an account at SimpleFIN Bridge and link your bank there.
2. Create a **setup token** and copy it.
3. In Arthatula, open **Transactions → Bank sync**, paste the token and
   tap **Connect**.

The token works once: your copy swaps it for a private connection that
stays on your server and never goes to your phone or browser. Arthatula
then pulls new transactions and balances when you open it (at most every
few hours) and you can tap **Sync now** any time. SimpleFIN itself
refreshes about once a day and goes back up to 90 days. **Disconnect**
stops it; what was already imported stays.

**Plaid (technical).** The original sync uses [Plaid](https://plaid.com)
with your own Plaid developer account and a small program running on a
computer that's always on, so it's for people comfortable with a
terminal. See the README's "Pairing the Plaid sync script" and "What the
app expects from the sync".

**Notifications.** The bell at the top shows what came in: each new
transaction from a sync, new pending charges, a pairing request from the
Plaid script, and a sync that failed. It checks every 30 seconds while
the app is open (and right away when you come back to it), and the
screens update with it, so there's no need to reload.

To get the same notifications on your phone when the app is closed, use
Telegram (free): in Telegram, message **@BotFather**, send `/newbot` and
follow the steps; it gives you a token. In Arthatula, open **Settings →
Advanced → Notifications on your phone**, paste the token and tap
**Connect**. Then open your new bot in Telegram, tap **Start**, and tap
**Connect** again. The bot says "Arthatula is connected" in that chat.
**Send a test** checks it; **Disconnect** stops it.

## 9. Privacy and safety

- Your data lives in a database in **your** Cloudflare account. Nobody
  else's copy can read it — including the person who shared this app
  with you.
- The app is locked behind your access code. Manage signed-in devices in
  **Settings → Access code & devices**, and sign out any you don't recognize.
- If you turn on AI, the text of an expense (and for Ask, your question
  plus budget totals) is sent to the provider you chose. Without a key,
  nothing leaves your account.
- The market recap only asks Finnhub for public prices and headlines;
  nothing about you is sent to it. The AI that writes the recap gets
  only those numbers and headlines, never your balances.
- Showing the app to someone? Tap the **eye** button first. It only hides
  what's on screen: it doesn't lock the app, so don't hand over an
  unlocked phone.

## 10. Help, something's wrong

**"Setup is locked" when I open the app the first time.** The setup
secret wasn't set. Cloudflare dashboard → **Workers & Pages** → your app
→ **Settings → Variables and Secrets** → add a secret named
`SETUP_SECRET` → deploy again.

**I forgot my access code.** On the sign-in screen tap **Forgot your
access code?**, enter your setup secret (the `SETUP_SECRET` you chose when
you deployed) and pick a new code. Your data stays as it is; every device,
the bank sync and any connected AI app are signed out, so sign in again
on each device (and pair the sync / create a new MCP token if you use
them). Wrong guesses count toward the same lock as sign-in: 5 tries per
10 minutes.

**I forgot the setup secret too** (or deleted it). Set a new one:
Cloudflare dashboard → **Workers & Pages** → your app → **Settings →
Variables and Secrets** → edit or add `SETUP_SECRET` → deploy again. Then
use **Forgot your access code?** with the new secret. The secret is only
ever checked at first setup and for this reset, so keep it set.

**The deploy failed in Cloudflare.** Open **Workers & Pages** → your
app → **Deployments** (or **Builds**) and read the last lines of the
log. If it isn't clear what to fix, delete the half-made app in the
Cloudflare dashboard and press the Deploy button again. Still stuck?
Open an issue on [GitHub](https://github.com/nisarg0606/arthatula/issues)
and paste those last lines.

**My copy isn't updating.** In your copy on GitHub, open **Actions**. If
it says workflows are turned off, press the green button to turn them on.
If **Update from the original** shows a red cross, open it: an issue in
your copy explains what stopped it (usually your own edit to a file the
update also changes). If you set `AUTO_UPDATE` to `false`, delete that
variable. GitHub also pauses daily jobs in a repository nobody has
touched for 60 days; the Actions tab then shows a button to turn it back
on. To update right now, press **Run workflow** there.

**The badge says "This browser only".** The app can't reach its database. Check
your connection and reload; if it stays, open the Cloudflare dashboard and
make sure the app has a D1 database bound as `DB`.

**The AI says my key is wrong.** Paste it again in Settings, check you
picked the right provider, and for Grok/OpenAI check your account has
credit.

**Market today says it couldn't get data.** "Check the key" means the
Finnhub key is wrong or was revoked: paste it again in **Settings →
Market data**. Other errors usually pass on their own; the app tries
again after 15 minutes.

**The Investments screen is empty.** It needs an account of type
**Investments** (see "Investments: connecting your brokerage"). The graph
needs at least two days of balances.

**On iPhone the page zooms or the bar is hard to tap.** Add the app to
your Home Screen (section 2): it then runs full screen, without Safari's
toolbar in the way.
