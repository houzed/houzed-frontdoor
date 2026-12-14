# houzed-frontdoor
Houzed AI - Front door

## Public changelog (`docs/`)

`docs/index.html` is a three-tab page published at [houzed.github.io/houzed-frontdoor](https://houzed.github.io/houzed-frontdoor/). Each tab renders one Markdown file:

| Tab | File | Audience | Content |
| --- | --- | --- | --- |
| Updates (default) | `docs/updates.md` | Business readers | A plain-language summary of each month |
| Releases | `docs/releases.md` | Developers | What merged to `main` in the last three months, with PR links |
| Releases archive | `docs/releases-archive.md` | Developers | Older months, loaded only when opened from "Older releases" |
| Coming soon | `docs/coming-soon.md` | Everyone | Built and in testing, in progress, and planned |

Tabs are linkable: `#updates`, `#releases`, `#releases-archive`, `#coming-soon` (`#planned` still works).

### Releases

- A release is a PR merged to `main` in `houzed-ai` or `houzed-agent`. Group each month's changes under **Enhancements**, **AI Skills**, and **Bug fixes**.
- Under the month heading, list the release PRs that shipped it. End each item with links to the feature PRs: `[#1365](https://github.com/houzed/houzed-ai/pull/1365)` or `[agent#26](https://github.com/houzed/houzed-agent/pull/26)`.
- AI Skills covers what the AI assistant can do (`houzed-agent`) and AI features in the app.
- Work merged to `dev` but not yet on `main` goes in Coming soon as `[Shipping soon]`, not in Releases.
- `releases.md` keeps only the three most recent months so the page stays fast. When a new month starts, move the oldest month, unchanged, to the top of `releases-archive.md`.

### Updates

One section per month, newest first, with a one-line theme in bold and a few bullets on what customers can now do. No PR links.

### Wording rules (all tabs)

This page is public. Keep the copy neutral:

- **Never name a vendor.** Name the kind of provider instead:

  | Instead of | Write |
  | --- | --- |
  | Auth vendor | auth provider |
  | Listing or MLS feed vendor | listing data source |
  | KYC vendor | identity verification provider |
  | Billing vendor | payments provider |
  | Email or SMS vendor | messaging provider |
  | Analytics vendor | analytics provider |
  | Cloud vendor | cloud host |

- **No internal details:** no env vars, secrets, endpoints, table or column names, infrastructure, CI, telemetry, design memos, customer or teammate names, emails, or pricing.
- PR links are fine. PR titles and descriptions stay on GitHub.

`scripts/check-copy.sh` fails on known vendor names and internal terms. It runs on every PR and before every deploy. Add new vendors to its list when you adopt them.

### Edit and preview

Edit the Markdown files, check the wording, then serve the folder (the page fetches the files, so it does not work from `file://`):

```sh
./scripts/check-copy.sh
bunx serve docs
# or
python3 -m http.server -d docs
```

Merging to `main` deploys the page through `.github/workflows/pages.yml`.
