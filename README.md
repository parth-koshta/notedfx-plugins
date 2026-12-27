# NotedFx plugins

The official [NotedFx](https://notedfx.com) plugin for **Claude** (Claude Code, Cowork and the Claude apps) and
**Codex / ChatGPT**. Your AI app keeps your trading journal for you: NotedFx brings in your MetaTrader 5, MetaTrader 4, cTrader,
Match-Trader or TradeLocker trades by itself, you say how the day went, and your AI fills in the journal, trade notes and ratings. It also reviews
your week, checks your limits (your own or your prop firm's), finds what costs you money and debriefs trades. It can't place, change or close a trade, and it doesn't give trading advice.

The Claude plugin is in [`plugins/notedfx`](plugins/notedfx) and the Codex plugin in
[`plugins/notedfx-codex`](plugins/notedfx-codex), each with a README on what it does.

## Install

You need a free NotedFx account with MT5, MT4, cTrader, Match-Trader or TradeLocker connected: [notedfx.com/connect](https://notedfx.com/connect).

**Claude Code**

```
/plugin marketplace add parth-koshta/notedfx-plugins
/plugin install notedfx@notedfx
```

**Claude apps (claude.ai, desktop, Cowork):** find **NotedFx** in the plugin directory, or add it as a custom
connector with the URL `https://notedfx.com/api/mcp`.

**Codex**

```
codex plugin marketplace add parth-koshta/notedfx-plugins
```

Then open the Plugins directory in Codex or the ChatGPT desktop app and install NotedFx.

**Any other MCP client:** connect to `https://notedfx.com/api/mcp`. It signs you in with OAuth; no key to copy.

## Layout

```
.claude-plugin/marketplace.json     Claude marketplace
.agents/plugins/marketplace.json    Codex marketplace
plugins/notedfx/                    Claude plugin: manifest, MCP server, skills (no images: the Claude
                                    directory refuses images and web addresses inside the plugin folder)
plugins/notedfx-codex/              Codex plugin: manifest, MCP server, skills, logo and icons
scripts/package-codex.sh            builds the ZIP for platform.openai.com/plugins
```

The skills are the same in both plugins, apart from a word or two in `getting-started`, which takes its ways to connect,
steps and links from the `check_connector` tool. Change a skill in both folders.

## License

MIT. Questions or problems: open an issue or email support@notedfx.com.
