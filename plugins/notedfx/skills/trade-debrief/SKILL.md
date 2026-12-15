---
name: trade-debrief
description: Debrief one trade from the user's NotedFx journal, covering fills, stop and target, R, how far it went for and against them (MFE/MAE), the candles around it and any rule breaks, then save their lesson as a trade note. Use when the user asks about a specific trade, "why did that trade lose", "debrief my last trade" or "replay that gold trade".
---

# Trade debrief

Walk the user through one trade with facts from NotedFx, then capture their own lesson.

## Steps

1. Find the trade. If the user describes it ("my last gold loss"), call `list_trades` with filters (`symbol`,
   `result`, `account`) and pick the match; if several fit, list them and ask which. Each row has `account_key` and
   `position_id`.
2. Call `show_trade` if it's available: where the app can show cards, it puts the result, the playbook steps, the rating
   and the note in the chat. Don't repeat what it shows. Then call `get_trade` for the full trade: fills, stop and target, gross and costs, R, MFE/MAE in R (when candles have
   synced) and the user's existing note and rating.
3. If candles are available, call `get_trade_replay` to see the bars around the entry and exit. Describe what price
   did in plain words: e.g. "went +1.4R in your favour within 20 minutes, then came back to the stop". On the Free
   plan Replay is NotedFx Pro ("… is part of NotedFx Pro"): use `get_trade_context` instead, which gives the same
   trade's candles.
4. Lay out the debrief:
   - **What happened:** entry, stop, target, exit, result in R and money, hold time, session.
   - **The path:** MFE and MAE in R, and whether the exit was at the stop, the target or by hand.
   - **Against the user's rules:** any rule-break tag on the trade, risk vs their risk cap.
   - **Similar trades:** optionally `ask_journal` with this trade's symbol/session/side to show how that kind of trade
     does for them overall (Pro; on Free, the matching `get_report` group, e.g. `symbol`).
5. Ask the user what they take from it. If they want it saved, call `set_trade_note` (merge in the existing note if
   it should stay) and/or set a 1–5 `rating`. Steps the user answers themself are saved with `set_trade_checks` and
   `judged_by` you; steps you judged from the candles are shown first and saved only once they agree. For a note pinned to a bar, use `add_replay_note` (Pro; on Free, put the
   bar's time in the trade note).

## Rules

- Describe; don't grade the user's decision or suggest what they should trade next.
- Only state MFE/MAE or price moves the tools return.
