# NotedFx plugins

The official [NotedFx](https://notedfx.com) plugin for **Claude** (Claude Code, Cowork and the Claude apps) and
**Codex / ChatGPT**. NotedFx is a trading journal that fills itself in from MetaTrader 5; this plugin lets your AI app
review your week, check your prop-firm limits, find what costs you money, debrief a trade and write your journal,
using your own synced trades. It can't place, change or close a trade, and it doesn't give trading advice.

The Claude plugin is in [`plugins/notedfx`](plugins/notedfx) and the Codex plugin in
[`plugins/notedfx-codex`](plugins/notedfx-codex), each with a README on what it does.

## Install

You need a free NotedFx account with MT5 connected: [notedfx.com/connect](https://notedfx.com/connect).

**Claude Code**

```
/plugin marketplace add parth-koshta/notedfx-plugins
/plugin install notedfx@notedfx
```

**Claude apps (claude.ai, desktop, Cowork):** add NotedFx as a custom connector with the URL
`https://notedfx.com/api/mcp`, or install the plugin from the directory once it's listed.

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

The skills are the same in both plugins, except that the Claude copy of `getting-started` takes its setup steps and
links from the `check_connector` tool. Change a skill in both folders.

## License

MIT. Questions or problems: open an issue or email support@notedfx.com.
