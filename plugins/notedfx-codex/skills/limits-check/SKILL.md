---
name: limits-check
description: Check how much room is left before the user's limits in NotedFx, on any kind of account. On a prop account, the firm's daily loss, max loss, profit target and minimum trading days. On the user's own account or a demo, the daily loss limit and max drawdown they set themselves. Use when the user asks "how much can I lose today", "am I close to my drawdown", "how far to target", "set my own loss limit", or about a prop challenge.
---

# Limits check

Give a clear, numbers-only status of each account against its limits. What those are depends on the account's type
(`kind` in `list_accounts`):

- **prop:** the firm's rules, as saved in NotedFx.
- **personal** (the user's own money) and **demo:** there's no firm. The only limits are the ones the user set for
  themselves, if any. Never speak of a challenge, phase, target or firm rules for these.

## Steps

1. Call `show_prop_limits`. Despite its name it covers every kind of account. Where the app can show cards, it puts each
   account's limits in the chat, the closest to a limit first. If that tool isn't available, call `list_accounts`: a prop
   account has its limits in `health`, any other has `own`.
2. If the card is shown, don't list its numbers again: say the one thing that matters in a sentence or two. If the app
   can't show cards, reply with one block per account (skip archived ones unless asked), the closest to a limit first:
   - **Prop account:** name, firm, phase, balance. Daily loss: limit, used today, room left. Max loss: where the floor
     is, static or trailing, and the room left. Target: how far is left, and trading days done vs required.
   - **Personal or demo account:** name, balance, profit on the money paid in, drawdown now. Then the limits they set:
     my daily loss limit and my max drawdown, each with used and left.
   - Give every amount in money and %.
3. If an account isn't live, its numbers are as of its last sync, not now. Say when that was. `check_connector` says
   why it isn't syncing.
4. If the user asks about a past day, call `get_journal_day` (the day is the MT5 server's trading day, `YYYY-MM-DD`):
   `daily_limits` has that day's loss against each account's daily limit, the firm's or the user's own. Which rules
   they broke is in `get_prop_rules_day`, or `get_prop_rules` for a run of days. Those two are NotedFx Pro: on the Free
   plan they answer "… is part of NotedFx Pro". Then don't retry.
5. If a **prop** account's rules aren't set, say so and offer to set them up:
   - Call `find_firm_rules` with the account. Pick the program and phase if they're clear; if not, show the choices and
     ask which is theirs.
   - Show the rules with their source and the date they were checked. Only after the user says yes, save them with
     `use_firm_rules`.
   - If the firm isn't there, use its own site or the user's screenshot, show what you found with its source, and save
     it with `set_account_settings` after they say yes. Leave a rule you couldn't find unset. Never invent one.
6. If a **personal or demo** account has no limits, that isn't a problem to fix. Say none are set, and offer once to save
   a daily loss limit, a max drawdown or both. Ask for the numbers, in money or %, and save them with
   `set_account_settings` (`own_daily_mode`, `own_daily_value`, `own_drawdown_mode`, `own_drawdown_value`) after they
   say yes. Never suggest a number.
7. If the type looks wrong (`kind_confirmed` is false, or the user speaks of a challenge on a personal account), ask
   once what it is and save their answer as `kind` with `set_account_settings`.

## Rules

- These are the limits saved in NotedFx and the account as NotedFx last saw it, not live broker data. Say so when it
  matters.
- State the room left; don't tell the user whether to take or skip a trade, or how big to size it.
- NotedFx can't trade and this plugin can't close or change positions.
