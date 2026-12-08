---
name: prop-firm-check
description: Check the user's prop-firm accounts against their limits from NotedFx, with room left on today's daily loss limit, distance to the max-loss floor, progress to the profit target and minimum trading days. Use when the user asks "how much can I lose today", "am I close to my drawdown", "how far to target", or about their prop challenge status.
---

# Prop-firm limits check

Give a clear, numbers-only status of each prop account against the limits the user set in NotedFx.

## Steps

1. Call `list_accounts`. For each account it returns name, firm, phase, starting and current balance, whether the
   connector is live, and its limits with how close it is to each.
2. Call `get_sync_status`. If an account last synced well before now while the user is trading, warn that the
   numbers may be stale: NotedFx only knows what MT5 has sent.
3. If the user asks about today or a specific day, also call `get_prop_rules_day` for that day (the day is the MT5
   server's trading day, `YYYY-MM-DD`). For a recent run of days, call `get_prop_rules`. Both are NotedFx Pro: on the
   Free plan they answer "… is part of NotedFx Pro". Then don't retry; `list_accounts` already has today's room on
   every limit, which is what this check needs.
4. Reply with one block per account (skip archived ones unless asked):
   - **Account:** name, firm, phase, balance.
   - **Daily loss:** limit, used today, room left (money and % of limit).
   - **Max loss:** floor or limit type (static/trailing), distance from current balance.
   - **Target:** profit target and how far is left; minimum trading days done vs required.
   - **Risk cap per trade** if set, and any trade today that went over it.
   Put the tightest constraint first if one account is near a limit.
5. If an account has no limits set, say so and point to NotedFx Settings → the account, or offer to set them with
   `set_account_settings` **only** with values the user gives you. Never invent a firm's rules.

## Rules

- These are the user's own configured limits as NotedFx last saw them, not live broker data. Say so when it matters.
- State the room left; don't tell the user whether to take or skip a trade, or how big to size it.
- NotedFx can't trade and this plugin can't close or change positions.
