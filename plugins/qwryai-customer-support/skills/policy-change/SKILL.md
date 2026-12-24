---
name: policy-change
description: "Rolls a changed policy, price or fact out to every place a QwryAI agent answers from: sources, instructions, channel instructions, greeting, suggested messages and procedures. Use for \"our return window is now 45 days\", \"shipping costs changed\", \"we stopped selling X, update everything\". Not for a brand new fact (use qwryai-teach-agent)."
---

# Policy change

One old answer left behind keeps being given. Find every copy first, then change them together. Every tool comes from the QwryAI MCP server.

## Pin it down

Ask for what is missing: the old rule, the new rule, from which date, and any exception (orders already placed, some countries, some products). Resolve the agent with `list_agents`; for several, repeat per agent.

## Find every copy (together)

- `search_knowledge` with the question customers ask, and again with the old value.
- `list_sources` with `search` = the likely names.
- `agent_instructions` for `systemPrompt`, `behaviorSystemPrompt`, `guardrails` and `requiredDisclaimers`; follow `nextOffset`.
- `get_chat_interface`: greeting, suggested messages, instructions per channel.
- `automation_drafts` with `kind: "playbook"`, then `get_automation_detail` for procedures about the topic.
- `query_conflicts`: sources that already disagree about it.
- `search_conversations` with the old value, `sender: "ai"`, last 30 days: how often the agent said it.

Read each hit in full before deciding (`get_source_content`, `read_source_document`).

## Change them

Show one table first: where, old text, new text. Then prepare:

| Where | Tool |
| --- | --- |
| Q&A or text source | `update_source_content` at its current version, whole document, everything else word for word |
| Website source | The website itself has to change first, then `start_training` |
| Instructions, channel instructions | `update_instructions` with the current `updatedAt` |
| Greeting, suggested messages | `update_chat_interface` |
| Procedure | `update_procedure` with all its steps, changing only the affected ones |

Each returns a review. Apply each with `apply_change` after the user approves it. Procedures then need `publish_draft`.

If the old rule still holds for some customers, write both rules with their dates. Don't delete the old one.

## Check

After training finishes, run the same `search_knowledge` calls. The old value should be gone. Offer a test chat that asks the question; say first that it uses credits.

## Report

Changed, still training, and what the user must fix by hand (website pages, files, email templates).
