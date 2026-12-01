---
name: find-leaks
description: Find where the user loses money in their NotedFx journal, by session, symbol, weekday, hour, hold time, risk size, rule breaks and trading right after a loss, with the numbers behind each. Use when the user asks "what's costing me money", "what are my worst habits", "which session is best for me", or wants to compare one kind of trade against the rest.
---

# Find the leaks

Show the user, with their own numbers, which parts of their trading make and lose money.

## Steps

1. Call `get_insights` for the patterns NotedFx already ranked by impact, each with its evidence.
2. Call `get_report` (no `group`, or the groups relevant to the question) to see results by session, symbol, side,
   weekday, hour, rule breaks, hold time and risk size.
3. To test a specific idea ("do I lose after a loss?", "is London worse than New York?"), call
   `get_filter_options` for valid values, then `ask_journal` with that filter. It compares matching trades against
   every other trade.
4. Report the top three leaks, worst first. For each: what it is, how many trades, win rate and total R vs the rest,
   and the money it cost. Then one or two things that work well, the same way.
5. Flag small samples plainly: under about 20 trades, call it a pattern to watch, not a finding.
6. If the user wants a leak tracked, offer a tag rule: `preview_tag_rule` first to show which trades match, then
   `create_tag_rule` once they agree. Tagged trades then show the tag and `ask_journal` can filter by it.

## Rules

- These are descriptive statistics on the user's past trades, not predictions. Don't tell the user what to trade.
- Never invent a filter value; take them from `get_filter_options`.
