---
name: journal-today
description: Write the user's NotedFx journal for a trading day, with the day's trades and numbers plus their notes on the plan, levels, what went well, tomorrow and mood. Use when the user says "journal today", "log my day", "write up today's trading" or wants to add notes to a day or a trade.
---

# Journal a day

Help the user write their daily journal from their own words, with the facts filled in from NotedFx.

## Steps

1. Pick the day: today unless the user names one. NotedFx days are the MT5 server's trading day (`YYYY-MM-DD`).
2. Call `get_journal_day` for that day. Show a short recap: each trade (symbol, side, R, net, session) and the day's
   net and R. Call `get_prop_rules_day` too and mention any rule break or daily-limit use. On the Free plan it answers
   "… is part of NotedFx Pro": skip it, and take today's daily-limit use from `list_accounts` instead.
3. If the day already has notes, show them and ask what to change rather than overwriting.
4. Ask the user, briefly and only for what's missing, about:
   - `draw`: their plan before the session
   - `levels`: the levels they were watching
   - `stand_aside`: when they chose not to trade
   - `went_well`: what went well
   - `tomorrow`: what they'll do tomorrow
   - `mood`: one of calm, rushed, revenge, tired
   The user can answer in one message; map it to the fields. Keep their wording. Tidy grammar only.
5. Show the notes you'll save and, once the user agrees, call `set_journal_day_notes` with just those fields. Each
   field you send replaces that field's text, so include anything that should stay.
6. For a note or star rating on one trade, use `set_trade_note` with the trade's `account_key` and `position_id`
   from the day's trades. The note text replaces the old text, so merge the old note in if it should stay.
7. If the user keeps a pre-trading checklist, `get_checklist` shows it and `tick_checklist` ticks a habit, only
   when they say they did it.

## Rules

- Write the user's reflections, not yours. Don't add trading advice or judgements they didn't make.
- Confirm before saving, and save only the fields the user gave.
