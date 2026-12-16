---
name: journal-today
description: Write the user's NotedFx journal for a trading day, with the day's trades and numbers plus their notes on the plan, levels, what went well, tomorrow and mood. Use when the user says "journal today", "log my day", "write up today's trading" or wants to add notes to a day or a trade.
---

# Journal a day

Help the user write their daily journal from their own words, with the facts filled in from NotedFx.

## Steps

1. Pick the day: today unless the user names one. NotedFx days are the MT5 server's trading day (`YYYY-MM-DD`).
2. Call `show_journal_day` for that day: where the app can show cards, it puts the day's result and the boxes of their
   journal in the chat, under their own names. Don't repeat what it shows. Call `get_journal_day` for the day's trades
   (and instead of the card, if `show_journal_day` isn't available or the app can't show cards: then give a short recap
   of each trade and the day's net in money, % and R). Its `daily_limits` has the day's loss
   against each account's daily limit, the firm's or the user's own: mention it if there is one. Call
   `get_prop_rules_day` for rule breaks. On the Free plan it answers "… is part of NotedFx Pro": then skip it.
3. If the day already has notes, show them and ask what to change rather than overwriting.
4. Ask the user, briefly and only for what's missing, about:
   - `draw`: their plan before the session
   - `levels`: the levels they were watching
   - `stand_aside`: when they chose not to trade
   - `went_well`: what went well
   - `tomorrow`: what they'll do tomorrow
   - `mood`: one of calm, rushed, revenge, tired
   Ask with the user's own names for the boxes, if they changed them (`prompts`). If they want different questions
   there, show the new names and save them with `set_journal_prompts`.
   The user can answer in one message; map it to the fields. Keep their wording. Tidy grammar only.
5. Show the notes you'll save and, once the user agrees, call `set_journal_day_notes` with just those fields. Each
   field you send replaces that field's text, so include anything that should stay. Then show the day again.
6. For a note or star rating on one trade, use `set_trade_note` with the trade's `account_key` and `position_id`
   from the day's trades. The note text replaces the old text, so merge the old note in if it should stay.
7. If the user keeps a pre-trading checklist, `get_checklist` shows it and `tick_checklist` ticks a habit, only
   when they say they did it.

## Rules

- Write the user's reflections, not yours. Don't add trading advice or judgements they didn't make.
- Confirm before saving, and save only the fields the user gave.
