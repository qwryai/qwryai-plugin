---
name: shift-handoff
description: "Writes an end-of-shift handoff for a support team from the QwryAI help desk and Inbox: what is open, unassigned or waiting, what the team did, and what the next shift should pick up first. Use for \"write the handoff\", \"end of shift summary\", \"what should the night team look at\". Read-only."
---

# Shift handoff

Read-only. Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`. Dates are whole UTC days, so a shift is reported by day; use the times in the results to narrow it down, and say what period you covered.

## Round 1 (together)

- `get_ticket_counts`
- `query_tickets` with `unassigned: true`, page 1
- `query_tickets` with `status: "open"`, page 1
- `query_tickets` with `status: "in_progress"`, page 1
- `query_tickets` with `status: "waiting_on_customer"`, page 1
- `query_conversations` for today with `activity_states: ["taken_over"]`: live chats a person is handling
- `get_agent_performance` for today: replies, notes and resolutions per person
- `list_helpdesk_agents`, page 1: names for the ids

## Round 2

`get_ticket_detail` for up to six tickets that look most pressing: high priority, unassigned, or waiting longest.

## The handoff

1. **Pick up first:** up to five tickets or live chats. For each: number, what the customer needs, what was already tried, the next step.
2. **Queue:** open, in progress, waiting on customer, unassigned.
3. **Live chats a person took over** that are still open: the AI doesn't reply in these until they are handed back.
4. **Today:** resolved, and who handled what.
5. **Watch:** the same problem from several customers.

Keep it to one screen. Lead with ticket numbers, not customer names. Only state what the tools show: if a ticket has no next step, write "no next step recorded".

Offer to post it to the team's channel or a document. Post only after the user approves the text.
