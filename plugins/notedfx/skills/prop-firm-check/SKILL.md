---
name: prop-firm-check
description: Check the user's prop-firm accounts against their limits from NotedFx, with room left on today's daily loss limit, distance to the max-loss floor, progress to the profit target and minimum trading days. Use when the user asks "how much can I lose today", "am I close to my drawdown", "how far to target", or about their prop challenge status.
---

# Prop-firm limits check

Give a clear, numbers-only status of each prop account against the limits the user set in NotedFx.

## Steps

1. Call `show_prop_limits`. Where the app can show cards, it puts each prop account's daily loss, max loss and target
   in the chat, the closest to a limit first. If that tool isn't available, call `list_accounts`: it has each account's
   limits and how close it is to each.
2. If the card is shown, don't list its numbers again: say the one thing that matters in a sentence or two. If the app
   can't show cards, reply with one block per account (skip archived ones unless asked), the closest to a limit first:
   - **Account:** name, firm, phase, balance.
   - **Daily loss:** limit, used today, room left (money and %).
   - **Max loss:** where the floor is, static or trailing, and the room left (money and %).
   - **Target:** how far is left (money and %), and minimum trading days done vs required.
3. If an account isn't live, its numbers are as of its last sync, not now. Say when that was. `check_connector` says
   why it isn't syncing.
4. If the user asks about a past day, call `get_prop_rules_day` (the day is the MT5 server's trading day,
   `YYYY-MM-DD`); for a recent run of days, `get_prop_rules`. Both are NotedFx Pro: on the Free plan they answer "… is
   part of NotedFx Pro". Then don't retry.
5. If a prop account's rules aren't set, say so and offer to set them up:
   - Call `find_firm_rules` with the account. Pick the program and phase if they're clear; if not, show the choices and
     ask which is theirs.
   - Show the rules with their source and the date they were checked. Only after the user says yes, save them with
     `use_firm_rules`.
   - If the firm isn't there, use its own site or the user's screenshot, show what you found with its source, and save
     it with `set_account_settings` after they say yes. Leave a rule you couldn't find unset. Never invent one.

## Rules

- These are the user's own configured limits as NotedFx last saw them, not live broker data. Say so when it matters.
- State the room left; don't tell the user whether to take or skip a trade, or how big to size it.
- NotedFx can't trade and this plugin can't close or change positions.
