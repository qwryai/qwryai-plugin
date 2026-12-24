---
name: sales-agent-setup
description: "Sets up a QwryAI agent to qualify visitors, collect their details and offer a meeting: lead form, booking Action, sales instructions, greeting and suggested messages. Use for \"make the bot qualify leads\", \"let visitors book a demo\", \"turn on lead capture\". Not for finding hot visitors (use buying-signals)."
---

# Sales agent setup

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`.

## Read first (together)

- `list_action_catalog` and `list_actions`: are Collect leads and a booking Action (Cal.com or Calendly) there, connected and allowed by the plan?
- `agent_configuration` for `updatedAt`, `agent_instructions` with `field: "systemPrompt"`, and `get_chat_interface`
- `get_procedure_context`: what a qualification procedure could use
- `search_knowledge` with "pricing" and "how do I get started": can the agent answer buyers at all?

## Agree on the plan

Ask in one message: who is a good customer, the two or three questions that tell you so, what happens for a good fit (book, or leave details) and for the rest, and what the agent must never promise.

## Build, in this order

1. **Lead capture:** read `get_action_build_schema` for `collect_leads`, then `build_action`. Ask only for the details the team will use. Every extra field loses people.
2. **Booking:** `build_action` with `calcom` or `calendly`. If the integration isn't connected, the user connects it in the dashboard first.
3. **Instructions:** `update_instructions` with a short sales section added to the current text: answer the question first, then ask one qualifying question at a time, offer the meeting only to a good fit, never invent a price or discount. Keep every other rule word for word.
4. **Greeting and suggested messages:** `update_chat_interface`. Suggested messages are questions a buyer would ask, not slogans.
5. **Procedure, only if the questions branch:** `create_procedure`.

Each is a review: show the exact text and apply it with `apply_change` after a yes. Actions and procedures stay drafts until `show_pending_changes` and `publish_draft` with their keys, which is a second approval.

## Check

Offer two test chats, one good fit and one poor fit. Say first that they use credits and show up in the agent's conversations. Don't submit a test lead form unless the user agrees, because it creates a real lead.

## Report

What is live, what is still a draft, and what the user must connect.
