# nonprofits.inward2onward.com

Source for https://nonprofits.inward2onward.com. A push to `main` publishes to the live site.

| File | What it is |
|---|---|
| `public/index.html` | The nonprofit page |
| `public/legal.html` | Privacy, cookie and terms page, served at `/legal` |
| `check.sh` | Runs before every deploy and stops it if something is wrong |
| `wrangler.jsonc` | Cloudflare settings for the `i2o-nonprofits` Worker |

## Edit the site

1. Change the file in `public/` and commit to `main`.
2. Wait for the check mark next to the commit on GitHub. Green means the deploy ran. Red means it stopped, and the live site stays as it was.
3. Open the live page and look at the change.

Uploading files straight to Cloudflare skips this repo. The next push would overwrite that upload.

## If a deploy fails

Open the red mark on the commit, then Details, and read the line that starts with `CHECK FAILED`. Fix that and push again.

## Undo a bad change

Fast: Cloudflare dashboard, Workers & Pages, `i2o-nonprofits`, Deployments, then roll back to an earlier version.
Then revert the commit here too, or the next push will publish the bad change again.

## When the Calendly link changes

Replace the link everywhere in `public/index.html` (6 places on 22 Dec 2026).
Then update the two Calendly lines in `check.sh` so the old link is blocked and the new one is required.
