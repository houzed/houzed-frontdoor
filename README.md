# houzed-frontdoor
Houzed AI - Front door

## Public changelog (`docs/`)

`docs/index.html` is a three-tab page (Releases, Updates, Planned) that renders these Markdown files:

| Tab | File | Content |
| --- | --- | --- |
| Releases | `docs/releases.md` | Monthly changes (Enhancements, Bug fixes, AI), last three months |
| Updates | `docs/updates.md` | Business milestones |
| Planned | `docs/coming-soon.md` | What is coming next |

Keep copy plain-language and public: say "listing provider" or "auth provider", never vendor names, and leave out technical internals.

### Edit and preview

Edit the Markdown files, then serve the folder (the page fetches the files, so it will not work from `file://`):

```sh
bunx serve docs
# or
python3 -m http.server -d docs
```

Tabs are linkable: `#releases`, `#updates`, `#planned`.
