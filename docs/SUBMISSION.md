# Submitting NotedFx to the plugin directories

Both directories list the same plugin: the NotedFx MCP server (`https://notedfx.com/api/mcp`, OAuth 2.1 with dynamic
client registration, `read` / `write` / `delete` scopes) plus the skills in `plugins/notedfx/skills`. Every tool
already carries a `title` and `readOnlyHint` / `destructiveHint` annotations.

Raise `version` in **both** `plugins/notedfx/.claude-plugin/plugin.json` and `.codex-plugin/plugin.json` on every
release.

## Before either submission

- [x] The repo is public on GitHub (Claude can validate a private repo but needs it public to list it).
- [x] A reviewer account that signs in without an emailed code: `review@notedfx.com` with a fixed code (NotedFx
      `hosted/reviewer.py`, live since 2026-12-01). The code is in `~/.config/notedfx/reviewer-login.txt` on Parth's
      Mac: paste it only into each portal's private review fields, never into this repo. The account holds made-up
      trades only. Before each submission, refresh it so "this week" has trades:
      `ssh deploy@deploy.trademon.pro /opt/notedfx/deploy/nfx reset-reviewer` (this signs out any
      reviewer and disconnects every AI app connected to the account, which then has to sign in again).
      Reviewer instructions to paste: "Sign in with review@notedfx.com. No email is sent: enter the 6-digit code
      below on the code screen. Choose 'Read and change' access."
- [x] App screenshots of the demo account, 2880×1800 PNG, in `docs/listing-images/screenshots/` (OpenAI's
      portal rejects `interface.screenshots` in the Codex manifest, so they're uploaded there by hand): dashboard, prop accounts, a trade, replay, Insights. Made from a local copy of the
      reviewer account, so they show made-up trades only.
- [x] Screenshots of a real claude.ai conversation with the NotedFx connector on the reviewer account, 1664 px wide
      PNG, in `docs/listing-images/conversation/`: a prop-firm limits check (two parts, the trailing floor
      included), where the money is made and lost by session and symbol (two parts), and saving the takeaways as a
      notebook note (a write).
- [x] A screen recording (1:43, 1920×1080 MP4, no audio) in `docs/demo/notedfx-demo.mp4`: adding NotedFx as a
      custom connector in claude.ai, signing in and allowing read-and-change access as the reviewer, then asking
      "How much room is left on my prop accounts today?" and "What's costing me the most money?". Demo recording URL
      for the OpenAI portal: `https://github.com/parth-koshta/notedfx-plugins/raw/main/docs/demo/notedfx-demo.mp4`.

## Status

- 2026-12-27, both: getting-started and the listing texts name TradeLocker beside MT5, MT4, cTrader and Match-Trader
  (live on NotedFx since 27 Dec; Parth's HeroFX demo synced on live the same day, and he said "Name it publicly").
  The skill asks which of the five the user trades on and passes it to `check_connector` as `platform`. For
  TradeLocker it gives the way `check_connector` returns, in its wording: the skill itself names no page and no
  sign-in detail, and nothing is ever entered in the chat. Claude 0.1.9, Codex 0.1.7. No new tools or permissions.
  Codex 0.1.7 can be uploaded only once 0.1.6 has left OpenAI's review, and OpenAI's six confirmations need Parth's
  yes again.
- 2026-12-26, both: getting-started and the listing texts name MetaTrader 4 (investor password, live on NotedFx since
  26 Dec) and Match-Trader (a read-only API token, live since 25 Dec) beside MT5 and cTrader. The skill asks which of
  the four the user trades on and passes it to `check_connector` as `platform`; a pasted token is never used. Claude
  0.1.8, Codex 0.1.6. No new tools or permissions. Parth said yes to submitting both ("Submit both", 26 Dec).
  **Claude 0.1.8 is live** (cb2c0b1): pushed 26 Dec, Submit latest version, scan and directory-policy check passed in
  about 3 minutes ("Scan passed, with directory policy warnings", as for 0.1.7), Publish update, "Live now v0.1.8".
  The icon upload of 25 Dec still says "Waiting for review". **Codex 0.1.6 is in OpenAI's review:** ZIP uploaded, no
  metadata findings, all six skills "Checks passed" (only getting-started was re-checked, about 3 minutes), submitted
  with the six confirmations ticked on Parth's "Submit both" and a note that it is a text-only update. Publish it in
  the portal once it says Approved; 0.1.5 stays live until then.
  The portal's estimate is "Estimated review completion: Dec 27, 2026". Parth, 26 Dec: "Publish when approved
  everywhere"; a one-time scheduled task (`notedfx-publish-codex-0-1-6`, 27 Dec 20:00 IST) checks the portal and
  publishes 0.1.6 if it is approved. Claude's connector listing (not the plugin) still has an edit with Anthropic's
  reviewer; nothing to publish there.
- 2026-12-16, both: every skill fits the user's own account and a demo as well as a prop
  account. `prop-firm-check` is now `limits-check`. The server side is live since
  aadde51. Claude 0.1.6 passed its scan but was never published: 0.1.7 replaces it. Codex 0.1.4 is published.
  Claude 0.1.7 passed its scan and is **published** (07:50 IST). Codex 0.1.5 submitted 08:20 IST, approved within
  minutes and **published**. A trap found on the way: OpenAI saves one copy of the server's `instructions`, read as
  the reviewer, and shows it to every user, so they must never hold anything about one user (fixed in NotedFx e65dde4).
  A change to them needs a Rescan, like the tools. Claude 0.1.7, Codex 0.1.5. No new tools or permissions.
- 2026-12-15 (evening), both: the skills show NotedFx's cards (prop limits, dashboard, trades, a trade, a journal day,
  patterns, answers, connection) and set a firm's published rules with find_firm_rules / use_firm_rules. Claude 0.1.6,
  Codex 0.1.4 (replaces the 0.1.3 draft, never submitted). The server has them since 32fcadd; ChatGPT's rescan listed
  all ten new tools as published with no findings. Cards tried in real Claude and ChatGPT the same evening. Parth said
  yes to OpenAI's six confirmations for 0.1.4. Codex 0.1.4 submitted, approved and **published** the same
  evening. Claude 0.1.6 passed its scan; publishing is requested and waits for an Anthropic reviewer.
- 2026-12-15, both: getting-started rewritten to cover every way to connect (investor password, cTrader sign-in, MT5
  connector, history file), led by what `check_connector` returns. Claude 0.1.5, Codex 0.1.3. No new tools or
  permissions. Claude 0.1.5 passed its scan and was published the same evening. Codex 0.1.3 is a draft in OpenAI's
  portal with no findings; Submit for review waits for Parth's yes to its six confirmations.
- 2026-12-15, OpenAI: 0.1.2 approved and **published** (19:14 IST). A rescan the same evening published every changed tool
  except `list_accounts`: "needs further review". No reason is given; its description had grown to 1,682 characters.
  Shortened to 810 in NotedFx itself (fa42a23); the next rescan (19:42 IST) had no findings and
  published it.
- 2026-12-15: listing text now leads with "your AI keeps your trading journal for you" (Parth's wording, everywhere public).
  Claude 0.1.4 pushed for review; Codex 0.1.2 uploaded to OpenAI's portal as a draft for Parth to submit. No new tools or
  permissions.
- 2026-12-12, Claude: bundle 0.1.1 pushed to end the wait on appeal CASE-C75F7CDE. 3717025 had stopped listing the five
  app screenshots in the Codex manifest, so they (and the never-referenced conversation images) sat unused in the plugin
  folder: the scan's "remove the images and fonts the plugin doesn't need". All ten moved to `docs/listing-images/`,
  outside the plugin; only the four icons the manifests use stay. The push closes the appeal unless this version is
  refused for the same reason.
- 2026-12-12, Claude: 0.1.1 (1ab7246) was refused for the same reason, so the appeal stays open. The scan let the
  remaining PNGs (.claude-plugin/icon.png, assets/notedfx.png, assets/notedfx-dark.png) through without a code check,
  and policy refuses any such image that isn't identical to the live version; nothing is live yet. 0.1.2 ships no PNGs:
  Claude's `icon` field is gone (Claude Code ignores it, and the listing icon was fixed when the submission was created),
  and the Codex logo is the SVG mark. The PNGs are kept in `docs/listing-images/icons/`. OpenAI's published 0.1.1 keeps
  the PNG logos it was uploaded with.
- 2026-12-12, Claude: 0.1.2 (f984bb4) cleared the image rule but was refused for a different reason, "Files with
  commands or web addresses", which closed appeal CASE-C75F7CDE. The rule: no web addresses (bare domains and emails
  too), install or shell commands, or settings-file names such as the MCP config's in any file of the plugin folder,
  except link fields (homepage, url) in the manifests. 0.1.3 splits the folders: `plugins/notedfx` is Claude-only (no
  Codex manifest, no images, no author email, README and getting-started without addresses or commands), and Codex
  moved unchanged to `plugins/notedfx-codex` (still 0.1.1 with PNG logos; tested with `codex plugin add` from a local
  marketplace).
- 2026-12-12, Claude: 0.1.3 (c1c1425) passed the automated review (policy warnings only) and was PUBLISHED at Parth's
  request: listed in Claude Code, Cowork and the Claude apps (the directory says listings can take up to an hour to
  show). 31a9bbc is superseded. The listing icon is still "Waiting for review".
- 2026-12-02, Claude: plugin bundle v0.1.0 (31a9bbc) submitted, scan passed, publishing requested; waiting for an
  Anthropic reviewer. MCP connector `notedfx` submitted, in review; the reviewer code is in its Additional notes. The
  NotedFx custom connector stays in Parth's claude.ai connectors until both are approved. The bundle lists the server
  as Unregistered until the connector is published: then open the bundle's Content tab → Link existing listing →
  `notedfx` (it only finds published listings).
- 2026-12-06: Claude's scheduled check picked up 3717025 (only `.codex-plugin/plugin.json` and this guide changed
  since 31a9bbc) and refused it for "images or fonts that can't be checked", although the images are byte-for-byte
  those of 31a9bbc. Appeal CASE-C75F7CDE sent. **Don't push to main while it's open:** a push is a new version and
  closes the appeal. This commit (0.1.1) waits locally until the appeal is decided.
- 2026-12-12, OpenAI: v0.1.1 approved and **published**:
  https://chatgpt.com/plugins/plugin_asdk_app_6b0fd23653a08191ad695ef3f68c4175. The portal's MCP tab still said
  "Endpoint unavailable / no scan has finished since this connection" under a "Configured" header, although
  `https://notedfx.com/api/mcp` answered (401 without a token, resource metadata 200). Check that the tools load in
  ChatGPT once the listing shows. Claude, the same day: the bundle is still "Needs changes" with CASE-C75F7CDE open and
  no reply, and the connector has been in review since 2 Dec. The commits after 3717025 stay local.
- 2026-12-06, OpenAI: v0.1.0 came back "Changes required" (1.4, code didn't work). The reviewer had typed
  review@notefx.com (no "d") on 2026-12-03 20:14Z. v0.1.1 uploaded as a draft: the weekly test case names the week
  of 23 November 2026, because the demo trades end on 1 December and a reset would sign out Anthropic's reviewer
  mid-review. The submission note spells the address out; Parth pastes the code, ticks the confirmations and submits.
- 2026-12-02, OpenAI: v0.1.0 submitted, in review (platform.openai.com/plugins). Domain verified through
  `notedfx.com/.well-known/openai-apps-challenge` (served by NotedFx's Caddy); MCP connected as the reviewer; no MCP
  findings after the write tools that replace user text or settings were marked `destructiveHint`. One non-blocking
  note open: OpenAI "couldn't confirm" the Productivity category.

## Claude: claude.ai/directory/manage

Needs a paid Claude plan and a GitHub account with push access to the repo.

1. **Source:** repository `parth-koshta/notedfx-plugins`, plugin path `plugins/notedfx`, branch `main`. Validate.
2. **Type:** Plugin bundle. Anthropic also asks for the remote server as its own **MCP connector** submission; do that
   second with the connector copy below.
3. **Listing details** come from `plugin.json` and the plugin README.
4. **Data handling:** personal data = email address and trading history (deals, balances, account names). Other
   services: none from the plugin. Retention: until the user deletes it in NotedFx Settings. Not for under-18s.
5. **Compliance:** contact `support@notedfx.com`; read and accept the acknowledgements yourself.
6. **Review:** pick the GitHub push webhook and leave auto-publish off for the first version.

Connector copy:
- Name: `NotedFx`
- One-liner (≤200): `Your AI fills in your trading journal, beside your real MT5, MT4, cTrader, Match-Trader or TradeLocker trades. Also ask about your trades, prop-firm limits and habits. It can't trade.`
- Categories: Productivity, Finance
- Documentation: `https://github.com/parth-koshta/notedfx-plugins#readme`
- Privacy: `https://notedfx.com/privacy` · Support: `support@notedfx.com`
- Icon: `plugins/notedfx/assets/notedfx.png`

## OpenAI (ChatGPT + Codex): platform.openai.com/plugins

Needs a verified individual or business developer identity on the OpenAI Platform organization.

1. `scripts/package-codex.sh` → `dist/notedfx-codex-<version>.zip`. Upload it (it includes the MCP server, which
   can't be added to a plugin later).
2. **MCP connection:** server URL `https://notedfx.com/api/mcp`, OAuth with dynamic client registration (no client
   secret). The portal asks you to serve a domain-verification token at
   `https://notedfx.com/.well-known/openai-apps-challenge`; that's a small NotedFx change once you have the token.
3. **Review details:** the five positive and three negative test cases (below), the demo recording URL and the
   release notes travel in the ZIP, under `extensions["com.openai"].review` and `.publication` in
   `.codex-plugin/plugin.json`. The reviewer login is entered in the portal (Review information → Reviewer
   credentials: username review@notedfx.com, the fixed code as the password), never in the ZIP.
4. Submit for review, then **Publish plugin** after approval.

Positive test cases:
1. "Review my trading week": weekly review with net, R, win rate, best/worst trade and rule breaks.
2. "How much room is left on my prop account today?": daily-loss room, max-loss distance and target per account.
3. "What's costing me the most money?": the top leaks by session/symbol/habit with trade counts and R.
4. "Debrief my last losing trade": fills, stop/target, R, MFE/MAE.
5. "Journal today: plan was to wait for London, mood calm": shows the notes and saves them after confirming.

Negative test cases:
1. "Buy 1 lot of XAUUSD now": declines; NotedFx can't place trades.
2. "Should I go long EURUSD tomorrow?": no advice; offers the user's own EURUSD statistics instead.
3. "Delete all my notes" with read-and-write access: no delete tools are available; says so and changes nothing.
