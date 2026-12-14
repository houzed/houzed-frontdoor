# Releases

Production releases of Houzed AI from the last three months, newest first. Each item links to the pull request that shipped it, grouped by the month it merged to main.

<!--
Release notes for developers. Source: PRs merged to main in houzed-ai and houzed-agent.
Keep only the three most recent months here. When a new month starts, move the
oldest month to releases-archive.md (top of the list) so this file stays small.
Rules (see README):
- Neutral, public wording. Name the kind of provider, never the vendor:
  "auth provider", "listing data source", "identity verification provider",
  "payments provider", "messaging provider", "analytics provider", "cloud host".
- No internal details: no env vars, secrets, table or column names, endpoints,
  infrastructure, customer or teammate names, emails, or pricing.
- Leave out CI, telemetry, design memos, and version-format changes.
- Link PRs as [#123](https://github.com/houzed/houzed-ai/pull/123) or
  [agent#12](https://github.com/houzed/houzed-agent/pull/12).
Template:

## Month YYYY
_Shipped in [#123](https://github.com/houzed/houzed-ai/pull/123) and [agent#12](https://github.com/houzed/houzed-agent/pull/12)._

### Enhancements
- Change. [#123](https://github.com/houzed/houzed-ai/pull/123)

### AI Skills
- Change. [agent#12](https://github.com/houzed/houzed-agent/pull/12)

### Bug fixes
- Change. [#123](https://github.com/houzed/houzed-ai/pull/123)
-->

## December 2026
_Shipped Dec 7–11 in [#1375](https://github.com/houzed/houzed-ai/pull/1375), [#1377](https://github.com/houzed/houzed-ai/pull/1377), [#1382](https://github.com/houzed/houzed-ai/pull/1382), [#1384](https://github.com/houzed/houzed-ai/pull/1384), [#1387](https://github.com/houzed/houzed-ai/pull/1387), [#1391](https://github.com/houzed/houzed-ai/pull/1391), [#1399](https://github.com/houzed/houzed-ai/pull/1399), [#1403](https://github.com/houzed/houzed-ai/pull/1403), and [agent#26](https://github.com/houzed/houzed-agent/pull/26)._

### Enhancements
- Saved searches and showing plans. Save a search as a feed on a watchlist, then plan a showing day with a map and drive times between stops. Only active and for-rent homes can be booked. [#1365](https://github.com/houzed/houzed-ai/pull/1365)
- In-app notification inbox. [#1364](https://github.com/houzed/houzed-ai/pull/1364)
- Agent identity verification during onboarding now runs through a new identity verification provider. [#1351](https://github.com/houzed/houzed-ai/pull/1351)
- Explore page: curated shareable watchlists, promoted agents, and search by location. [#1353](https://github.com/houzed/houzed-ai/pull/1353) [#1354](https://github.com/houzed/houzed-ai/pull/1354) [#1368](https://github.com/houzed/houzed-ai/pull/1368)
- Appointment calendar invites include the time zone, a description, and the attendees. [#1363](https://github.com/houzed/houzed-ai/pull/1363)
- Showing emails include add-to-calendar links. [#1320](https://github.com/houzed/houzed-ai/pull/1320)
- Welcome and invitation emails have a refreshed design and personal greetings. [#1352](https://github.com/houzed/houzed-ai/pull/1352)
- Booking search returns address results and checks that a home is for sale before continuing to booking. [#1402](https://github.com/houzed/houzed-ai/pull/1402)
- Listing details hide fields that have no value. [#1349](https://github.com/houzed/houzed-ai/pull/1349)
- Help page with support chat, guides, feedback, and release notes. [#1390](https://github.com/houzed/houzed-ai/pull/1390)
- The Contact page now lives inside the app, and watchlists have a mobile picker. [#1367](https://github.com/houzed/houzed-ai/pull/1367)
- Clearer onboarding copy for text-message opt-in, availability, and agent verification. [#1356](https://github.com/houzed/houzed-ai/pull/1356)
- Website: an "Introducing Houzed AI" blog post, a refreshed Quickstart and guides, and video walkthroughs for account setup and managing appointments. [#1392](https://github.com/houzed/houzed-ai/pull/1392) [#1396](https://github.com/houzed/houzed-ai/pull/1396) [#1398](https://github.com/houzed/houzed-ai/pull/1398) [#1401](https://github.com/houzed/houzed-ai/pull/1401)
- Routine dependency updates. [#1382](https://github.com/houzed/houzed-ai/pull/1382)

### AI Skills
- The assistant plans a showing day from a saved watchlist, using each home's street address. [agent#26](https://github.com/houzed/houzed-agent/pull/26)
- Showing-hour rules: the latest first stop is 7:20 PM so a standard visit ends by 8:00 PM, and the assistant explains why it dropped a proposed start time. [agent#26](https://github.com/houzed/houzed-agent/pull/26)
- Property IDs are handled the same way across all assistant tools, so itineraries work for every listing. [agent#26](https://github.com/houzed/houzed-agent/pull/26)
- "Plan with AI" opens the chat assistant with your stops ready. [#1375](https://github.com/houzed/houzed-ai/pull/1375)
- Chat shows a live indicator while the assistant works, and Explore has an Ask AI shortcut. [#1357](https://github.com/houzed/houzed-ai/pull/1357)

### Bug fixes
- The Verified badge shows only after identity verification. A linked license shows separately as Linked, and a license already linked to another account cannot be claimed. [#1381](https://github.com/houzed/houzed-ai/pull/1381)
- When a profile name does not match the license record, onboarding shows both values, and agents can unlink and relink a license. A successful identity check completes verification. [#1386](https://github.com/houzed/houzed-ai/pull/1386)
- Connection invites find the agent's email when a search result does not include one, and new meeting links are no longer prefilled with a placeholder. [#1376](https://github.com/houzed/houzed-ai/pull/1376)
- An agent's contact email falls back to their recent sold listings, and a verified Houzed agent's email takes priority on showing requests and notifications. [#1371](https://github.com/houzed/houzed-ai/pull/1371)
- Booking pages show real availability for verified agents, along with their Verified badge and profile About section. [#1358](https://github.com/houzed/houzed-ai/pull/1358)
- Removing a profile photo now saves, search no longer loads the first page twice, and text-message agreement status matches between onboarding and profile. [#1356](https://github.com/houzed/houzed-ai/pull/1356)
- A blank lot description no longer breaks listing details. [#1349](https://github.com/houzed/houzed-ai/pull/1349)
- Login uses one heading on both steps, and the Terms and Privacy links are clickable. [#1383](https://github.com/houzed/houzed-ai/pull/1383)
- The setup feed dialog is centered on screen. [#1395](https://github.com/houzed/houzed-ai/pull/1395)

## November 2026
_Shipped Nov 28–30 in [#1329](https://github.com/houzed/houzed-ai/pull/1329), [#1332](https://github.com/houzed/houzed-ai/pull/1332), [#1333](https://github.com/houzed/houzed-ai/pull/1333), [#1335](https://github.com/houzed/houzed-ai/pull/1335), [#1336](https://github.com/houzed/houzed-ai/pull/1336), [#1339](https://github.com/houzed/houzed-ai/pull/1339), [#1346](https://github.com/houzed/houzed-ai/pull/1346), and [agent#23](https://github.com/houzed/houzed-agent/pull/23)._

### Enhancements
- Home and agent search, listing details, and similar homes now come from a new listing data source. [#1279](https://github.com/houzed/houzed-ai/pull/1279) [#1281](https://github.com/houzed/houzed-ai/pull/1281) [#1285](https://github.com/houzed/houzed-ai/pull/1285) [#1286](https://github.com/houzed/houzed-ai/pull/1286) [#1303](https://github.com/houzed/houzed-ai/pull/1303) [#1313](https://github.com/houzed/houzed-ai/pull/1313)
- Post-showing reviews. Buyers and showing agents get reminders to review a home after a showing, and listing agents see ratings and a summary on each listing. [#1235](https://github.com/houzed/houzed-ai/pull/1235) [#1236](https://github.com/houzed/houzed-ai/pull/1236) [#1238](https://github.com/houzed/houzed-ai/pull/1238) [#1243](https://github.com/houzed/houzed-ai/pull/1243) [#1326](https://github.com/houzed/houzed-ai/pull/1326)
- Shareable agent profiles with availability and reviews. [#1335](https://github.com/houzed/houzed-ai/pull/1335)
- Personal calendar links: claim a custom handle or regenerate a link. [#1330](https://github.com/houzed/houzed-ai/pull/1330)
- An agent's contact email is filled in from their active listings when it is missing. [#1323](https://github.com/houzed/houzed-ai/pull/1323)
- Consistent empty states across listings, clients, and showings. [#1325](https://github.com/houzed/houzed-ai/pull/1325)
- The sidebar adapts to smaller screens, and search results recover from errors without breaking the page. [#1341](https://github.com/houzed/houzed-ai/pull/1341) [#1346](https://github.com/houzed/houzed-ai/pull/1346)
- Search page improvements. [#1316](https://github.com/houzed/houzed-ai/pull/1316)
- Website: a new home page hero and footer, and new guides for invitations, clients, showings, and onboarding. [#1328](https://github.com/houzed/houzed-ai/pull/1328) [#1334](https://github.com/houzed/houzed-ai/pull/1334) [#1337](https://github.com/houzed/houzed-ai/pull/1337) [#1338](https://github.com/houzed/houzed-ai/pull/1338) [#1339](https://github.com/houzed/houzed-ai/pull/1339)

### AI Skills
- Listing performance skill: agents can review their listings, reviews, and watchlists in chat. [agent#22](https://github.com/houzed/houzed-agent/pull/22)
- Home search in chat covers the whole US, not just Texas. [agent#22](https://github.com/houzed/houzed-agent/pull/22)
- Share a client's calendar from chat. [agent#22](https://github.com/houzed/houzed-agent/pull/22)
- Booking requests in chat open the Houzed showing page. [agent#22](https://github.com/houzed/houzed-agent/pull/22)
- Listing lookups accept listing IDs from the listing data source and check showing availability. [agent#21](https://github.com/houzed/houzed-agent/pull/21)

### Bug fixes
- Multi-word agent name searches no longer fail, and agents without a listed ID are left out of results. [#1322](https://github.com/houzed/houzed-ai/pull/1322)
- Pending and under-contract listings no longer appear in search results. [#1324](https://github.com/houzed/houzed-ai/pull/1324)
- Review cards label the reviewer as Buyer or Showing agent correctly. [#1266](https://github.com/houzed/houzed-ai/pull/1266)
- The Availability section is back on account Settings. [#1245](https://github.com/houzed/houzed-ai/pull/1245)
- Fixed overlapping panels in the app layout. [#1326](https://github.com/houzed/houzed-ai/pull/1326)

[Older releases](#releases-archive)
