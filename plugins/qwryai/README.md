# QwryAI

Run your QwryAI agents in plain words: teach them, fix wrong answers, change how they behave, read conversations and work the help desk. It connects your assistant to your own QwryAI workspace.

## What you can ask

| Job | Try |
|---|---|
| Health check | "How is my agent doing?", "is anything failing?" |
| Fix wrong answers | "Why did the agent say we ship to Brazil?", "why do so many chats reach my team?" |
| Teach it facts | "We now close at 6pm", "train it on this document" |
| Change how it behaves | "Make it friendlier", "never discuss competitors" |
| What customers say | "What are customers asking about?", "any complaints about delivery?" |
| Work the help desk | "Go through my queue", "draft a reply to TKT-12" |
| Several agents | "Compare my agents", "add this rule to all of them" |

Changes to your agent are shown to you first, with the text before and after, and are saved only after you approve them. Test chats use credits and appear in your conversations, so the assistant asks before starting one.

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

## Sign in

The plugin uses QwryAI's MCP server at `https://api.qwryai.com/mcp-oauth`. The first time a QwryAI tool runs, you sign in to QwryAI and choose what the connection may do. There is no API key to copy. The tools need a paid QwryAI plan.

## Data

The plugin reads and changes data in your own QwryAI workspace only, through QwryAI's MCP server. It runs no code on your computer and sends nothing to any other service. Privacy policy: https://www.qwryai.com/privacy-policy

## Help

Guide: https://www.qwryai.com/docs/developer-guides/mcp/ · Email: support@qwryai.com
