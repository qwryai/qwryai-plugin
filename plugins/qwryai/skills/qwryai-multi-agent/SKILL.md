---
name: qwryai-multi-agent
description: Compare several QwryAI agents side by side, or apply one change to many of them — the same rule, greeting, model or Q&A. Use for "compare my bots", "which agent uses which model", "add this rule to all my agents", "give every agent the new returns Q&A". For one agent, use qwryai-edit-agent or qwryai-teach-agent.
---

# Many agents

Every tool here comes from the QwryAI MCP server. `list_agents` returns every agent's `id`, `name`, `status` and training state, 20 per page; follow `page` while `hasMore` is true.

## Compare

Per agent, five agents at a time, together:

- `agent_configuration` — model, temperature, citations, language
- `get_chat_interface` — display name, welcome and suggested messages
- `get_sources_summary` — source counts
- For "how are they doing": `get_analytics_summary` for the window (default the last 7 days, UTC `YYYY-MM-DD`) and `get_ticket_counts`

Show one table with only the columns the question needs, and point out the differences. Over 10 agents, do the first 10 and ask before continuing.

## One change to many agents

1. Confirm the list of agents with the user.
2. For each agent, read the current value first (`agent_configuration` for `updatedAt`, plus `agent_instructions` or `get_chat_interface` as needed). Agents differ: never copy one agent's full instructions onto another.
3. Prepare the change per agent — `update_instructions`, `update_chat_interface`, `update_model`, `update_styles` or `add_qna_pairs` — with that agent's own `expectedUpdatedAt`, changing only the requested part and keeping everything else word for word.
4. Show the user a list: agent, before, after. Each tool returns its own `reviewId`.
5. After the user approves, call `apply_change` for each `reviewId`, five at a time. Stop at the first unexpected error and report "applied to 6 of 9" with which failed and why.
6. A new Q&A isn't live until it is trained: `check_training_status`, then `start_training` per source when needed (each is its own review).

## Watch out

- A review rejected as stale means that agent changed after you read it: read it again and prepare that one again.
- Never apply under an approval given for a different agent or a different change.
