---
name: sales-report
description: "Reports what a QwryAI agent did for sales over a week or month: conversations with buying intent, what buyers asked, channels, unanswered sales questions and the change from the period before. Use for \"weekly sales report from the bot\", \"what are buyers asking\", \"is the agent helping sales\"."
---

# Sales report

Read-only. Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`. Period: the last full week, Monday to Sunday UTC, unless the user names another. Compare it with the period of the same length just before.

## Collect (together)

- `get_analytics_summary` for both periods: it also shows which Actions ran, such as Collect leads or a booking Action
- `get_conversation_facets` for both periods with `fields: ["topics", "source"]`
- `search_conversations` for both periods with `sender: "customer"` for "price" and "demo", plus the business's own buying words
- `query_knowledge_gaps` with `view: "open"`, page 1
- `list_actions`: whether lead capture and booking are switched on

Read up to eight of the strongest conversations with `get_conversation_detail`.

## The report

1. **Headline:** the one change that matters, with its number.
2. **Numbers:** conversations, conversations with buying words, runs of lead and booking Actions if shown, each with the period before.
3. **What buyers asked:** the top five questions, and whether the agent answered them.
4. **Best conversations:** up to five, with id, channel and what they want.
5. **Leaks:** where buyers stopped, such as an unanswered price question or no way to leave details.
6. **Next:** at most three actions.

## Rules

- Conversations with buying words come from a text search over the 2000 most recent conversations. Call them that, not "leads".
- This server doesn't list captured leads or revenue. Don't estimate either. Point to the QwryAI dashboard for leads, and to the CRM for deals.
- Under 20 conversations, say the sample is small.
- No customer names, emails or phone numbers.
