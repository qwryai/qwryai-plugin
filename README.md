# QwryAI plugins for Claude Code, Codex and Cursor

QwryAI runs AI agents that answer customers on your website, WhatsApp, Instagram, Messenger, email and phone, with a help desk for your team. These plugins connect your assistant to your own QwryAI workspace and add ready-made skills for support and sales work.

There is nothing to host and no API key to paste. The server runs at `https://api.qwryai.com/mcp-oauth` and signs you in with OAuth. The tools need a paid QwryAI plan. Full guide: [QwryAI MCP server](https://www.qwryai.com/docs/developer-guides/mcp/).

## Plugins

| Plugin | For | What it adds |
|---|---|---|
| [`qwryai`](plugins/qwryai) | Anyone who runs a QwryAI agent | Health checks, fixing answers, teaching facts, settings, conversation insights and the help desk |
| [`qwryai-customer-support`](plugins/qwryai-customer-support) | Support teams | Support reports, knowledge gaps, policy changes, launch updates, shift handoffs, bug clusters and procedures |
| [`qwryai-sales`](plugins/qwryai-sales) | Sales teams | Buying signals, call prep, follow-up drafts, objections, a sales report and lead capture setup |

All three use the same server, and each includes the general skills its team needs. Install one.

## Install

Claude Code:

```
/plugin marketplace add qwryai/qwryai-plugin
/plugin install qwryai@qwryai
```

Codex:

```
codex plugin marketplace add qwryai/qwryai-plugin
codex plugin add qwryai@qwryai
```

If you already added a server named `qwryai` by hand, remove it first. Clients keep one entry per name, so the plugin would look like it did nothing.

For a team plugin, replace `qwryai@qwryai` with `qwryai-customer-support@qwryai` or `qwryai-sales@qwryai`.

Cursor: copy `plugins/qwryai` to `~/.cursor/plugins/local/qwryai` and reload Cursor.

Other apps, such as Claude, ChatGPT and Perplexity: add `https://api.qwryai.com/mcp-oauth` as a custom connector. The [guide](https://www.qwryai.com/docs/developer-guides/mcp/) has the steps for each.

## How changes work

Tools that change your agent prepare a review first. You see the text before and after, and nothing is saved until you approve it. A review expires after 15 minutes. Messages to customers and test chats have no review, so the skills tell the assistant to ask you each time.

The connection can never do more than your own role in the workspace. To end it, open **Workspace settings › General › Connected apps** in QwryAI and select **Revoke**.

## Working on this repository

The general skills live in `plugins/qwryai/skills`. After changing one, run `./sync.sh` to copy it into the team plugins, and raise `version` in the three `plugin.json` files of each plugin you changed.

## Help

Email support@qwryai.com. Privacy policy: https://www.qwryai.com/privacy-policy
