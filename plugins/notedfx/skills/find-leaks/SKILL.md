---
name: find-leaks
description: Find where the user loses money in their NotedFx journal, by session, symbol, weekday, hour, hold time, risk size, rule breaks and trading right after a loss, with the numbers behind each. Use when the user asks "what's costing me money", "what are my worst habits", "which session is best for me", or wants to compare one kind of trade against the rest.
---

# Find the leaks

Show the user, with their own numbers, which parts of their trading make and lose money.

## Steps

1. Call `get_report` (no `group`, or the groups relevant to the question) to see results by session, symbol, side,
   weekday, hour, rule breaks, hold time and risk size. Each group's win rate, average R and net against the
   account's overall numbers is where the leaks show.
2. Call `show_patterns` for the patterns NotedFx already ranked by impact: where the app can show cards, they appear in
   the chat, so don't list them again. Use `get_insights` to read every pattern yourself, or if `show_patterns` isn't
   available.
3. To test a specific idea ("do I lose after a loss?", "is London worse than New York?"), call
   `get_filter_options` for valid values, then `show_answer` with that filter (`ask_journal` takes the same filters, for
   looking things up yourself or if `show_answer` isn't available). It compares matching trades against
   every other trade. On Free, answer from the `get_report` group that holds the idea instead (the London row
   against the New York row), and say it's a group-level comparison.
4. Report the top three leaks, worst first. For each: what it is, how many trades, win rate and total R vs the rest,
   and what it cost in money and %. Then one or two things that work well, the same way.
5. Flag small samples plainly: under about 20 trades, call it a pattern to watch, not a finding.
6. If the user wants a leak tracked, offer a tag rule: `preview_tag_rule` first to show which trades match, then
   `create_tag_rule` once they agree. Tagged trades then show the tag and `ask_journal` can filter by it. On Free,
   offer a daily checklist habit instead (`add_checklist_item`, with the user's wording).

## On the Free plan

`show_patterns`, `show_answer`, `get_insights`, `ask_journal`, `get_filter_options` and the tag-rule tools are NotedFx Pro: on Free they answer
"… is part of NotedFx Pro". Don't retry them. Build the answer from `get_report` alone, which is enough to name the
leaks, and say once, briefly, that Pro adds ranked patterns and any-filter comparisons. Don't push the upgrade.

## Rules

- These are descriptive statistics on the user's past trades, not predictions. Don't tell the user what to trade.
- Never invent a filter value; take them from `get_filter_options`.
