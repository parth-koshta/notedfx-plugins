---
name: weekly-review
description: Review the user's trading week (or any ISO week) from their NotedFx journal, with net P&L, R, win rate, best and worst trades, rule breaks and the one habit that cost the most. Use when the user asks to review their week, "how did I do this week", or for a weekly recap.
---

# Weekly review

Build an honest, short review of one trading week from the user's own NotedFx data.

## Steps

1. Work out the week. Default to the current ISO week; if it's Saturday/Sunday or the user says "last week", use the
   week they mean. Weeks are ISO weeks like `2026-W48`. If the user has several accounts and names one, pass its key
   or name as `account`; otherwise use `all`.
2. Call `get_weekly_review` for that week. It returns the week's numbers by day, best and worst trades and rule breaks.
   If `show_dashboard` is available, call it for the same dates (`date_from`, `date_to`) so the week's results show as a
   card where the app can show cards. Don't repeat the card's numbers in words.
3. For context, call `get_prop_rules` (rules kept and broken) and `get_insights` (patterns ranked by impact).
   Use `get_report` with a `group` such as `session` or `symbol` only if it adds something the review lacks.
   `get_prop_rules` and `get_insights` are NotedFx Pro: on Free they answer "… is part of NotedFx Pro". Then don't
   retry; take rule breaks from `get_weekly_review` and the costliest pattern from `get_report`, and leave the Pro
   note out of the review.
4. Write the review in this order, briefly:
   - **The week in one line:** net P&L in money and %, total R, trades, win rate.
   - **By day:** one line per trading day (net, R, trade count). Flag the worst day.
   - **Best and worst trade:** symbol, side, R, and one fact about each (session, hold time, rule break).
   - **Rule breaks:** what broke, how often, and what they cost in R.
   - **One thing to look at:** the single pattern that cost the most this week, with its numbers. Phrase it as a
     question for the user to think about, not an instruction.
5. Ask if they want it saved. Only if they say yes, call `create_notebook_note` with category `weekly_review`, a
   title like "Week 2026-W48", the review text, and any reflections the user
   added in their own words.

## Rules

- Speak to the kind of account (`kind` in `list_accounts`): progress to a target and a firm's limits only for a prop
  account; profit on the money paid in and drawdown for the user's own. Call a demo a demo.

- Use only numbers the tools return; say "not enough trades" rather than drawing conclusions from 1–3 trades.
- Report the user's own results. Don't predict markets, recommend trades, sizes or entries, or give financial advice.
- Nothing is saved unless the user asks.
