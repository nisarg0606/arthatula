# Running the original deployment

This page is for the maintainer of `nisarg0606/arthatula`. If you want
your own copy of Arthatula, you don't need any of it: use the
**Deploy to Cloudflare** button in the [README](../README.md#get-your-own-copy-about-5-minutes-free)
or follow [the guide](GUIDE.md#1-get-your-own-copy-5-minutes).

## How the two kinds of deployment differ

| | The original | A copy made with the Deploy button |
|---|---|---|
| Runs on | Cloudflare **Pages** (`functions/` is Pages' routing) | a Cloudflare **Worker** (`worker.js` routes `/api/*` to the same handlers) |
| Database | the D1 database shared with the older `monthly-budget` app | its own new D1 database, created on the first deploy, empty |
| Deployed by | `.github/workflows/deploy.yml` (this repo's secrets) | Cloudflare Workers Builds, on every push to the copy |
| Updated by | merging a pull request here | `.github/workflows/upstream-sync.yml` in the copy, once a day |

Nothing of the original's reaches a copy except the code. `wrangler.toml`
has no database id, no secret is stored in the repository, and the
deploy job here only runs when this repository's own variables are set
(a copy has none, so its deploy job is skipped). A copy's first visitor
needs that copy's own `SETUP_SECRET` to set it up.

## Deploying the original

`.github/workflows/deploy.yml` deploys when a pull request is merged into
`main` (or from **Actions → Test and deploy → Run workflow**). It writes
the Pages config at deploy time from these repository settings
(**Settings → Secrets and variables → Actions**):

- secret `CLOUDFLARE_API_TOKEN` (Cloudflare Pages: Edit and D1: Edit)
- variables `CLOUDFLARE_ACCOUNT_ID`, `D1_DATABASE_ID`, `PAGES_PROJECT`

Every pull request runs the unit tests and the browser tests. **Only a
commit that came through a merged pull request is deployed.** A commit
pushed straight to `main` is tested but not shipped (the run shows a
"Not deployed" warning). So every change, by a person or an AI agent,
goes: branch → pull request → tests pass → merge → deploy.

Data in D1 is untouched by deploys: the API creates and updates its
tables itself on first use.

## How copies pick up a release

Within a day of a merge here, each copy's **Update from the original**
job applies what changed since its last update as one commit, and
Cloudflare redeploys the copy from that push. So:

- **Keep `main` deployable.** Whatever is on `main` reaches every copy
  within a day, without its owner looking at it.
- **Make database changes additive.** A copy's database has whatever
  tables and columns its last version made. New code must create what it
  needs on first use (as `ensureV2` and friends do), and must still run
  on a database that an older version wrote.
- **Never put personal values in the code.** Names, account numbers,
  merchant rules that only fit one person, or keys reach every copy.
  Personal settings belong in the app's own database (Settings), where
  each copy keeps its own.
- **Workflow files reach copies only if their owner added a token**
  (`UPSTREAM_SYNC_TOKEN`). Without one, a change in `.github/workflows/`
  is held back in that copy and an issue there says so. Change workflow
  files only when needed.
- **A copy with its own edits** can clash with a change here. The copy
  then stays as it is and an issue tells its owner how to catch up.

`tests/upstream-sync.test.mjs` runs `.github/upstream-sync.sh` against
throwaway repositories (first update, held-back workflows, clashes, a
copy made while a change was being merged, a GitHub fork). To try a copy
end to end without Cloudflare: `printf 'SETUP_SECRET=test\n' > .dev.vars`
then `npx wrangler@4.50.0 dev --local` runs the Worker with a fresh,
empty local database.

## Backups

The nightly encrypted backup of the shared database runs in the original
`monthly-budget` repository (`.github/workflows/backup.yml` there): it
exports the database, gzips it, encrypts it with AES-256 using that
repo's `BACKUP_PASSPHRASE` secret, and keeps the encrypted file as a
workflow artifact for 90 days. Both apps use the same database, so that
one backup covers this app too.

To restore, download an artifact from the backup run, then:

```
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in budget-YYYY-MM-DD.sql.gz.enc -out backup.sql.gz
gunzip backup.sql.gz   # backup.sql recreates every table and row
```

D1 also keeps its own point-in-time history ("Time Travel") for recent
days.
