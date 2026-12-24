# QwryAI Customer Support

For support teams on QwryAI: weekly reports, knowledge gaps, policy changes, launch updates, shift handoffs, bug clusters and procedures. It connects your assistant to your own QwryAI workspace.

It also includes the general QwryAI skills your team needs, so install one QwryAI plugin, not several.

## What you can ask

| Job | Try |
|---|---|
| Support report | "Write this week's support report for leadership" |
| Knowledge gaps | "What couldn't the agent answer this month?" |
| Policy change | "Our return window is now 45 days, update everything" |
| Launch update | "Get the agent ready from these release notes" |
| Shift handoff | "Write the end-of-shift handoff" |
| Bug cluster | "Are several customers hitting the checkout error?" |
| Procedure | "Build a refund flow" |

Changes to your agent are shown to you first, with the text before and after, and are saved only after you approve them. Test chats use credits and appear in your conversations, so the assistant asks before starting one.

## Install

Claude Code:

```
/plugin marketplace add qwryai/qwryai-plugin
/plugin install qwryai-customer-support@qwryai
```

Codex:

```
codex plugin marketplace add qwryai/qwryai-plugin
codex plugin add qwryai-customer-support@qwryai
```

If you already added a server named `qwryai` by hand, remove it first. Clients keep one entry per name, so the plugin would look like it did nothing.

## Sign in

The plugin uses QwryAI's MCP server at `https://api.qwryai.com/mcp-oauth`. The first time a QwryAI tool runs, you sign in to QwryAI and choose what the connection may do. There is no API key to copy. The tools need a paid QwryAI plan.

## Data

The plugin reads and changes data in your own QwryAI workspace only, through QwryAI's MCP server. It runs no code on your computer and sends nothing to any other service. Privacy policy: https://www.qwryai.com/privacy-policy

## Help

Guide: https://www.qwryai.com/docs/developer-guides/mcp/ · Email: support@qwryai.com
