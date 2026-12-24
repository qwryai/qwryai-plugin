---
name: support-report
description: "Writes a weekly or monthly customer support report for leadership from a QwryAI agent and its help desk: volume, share resolved by the AI, escalations, ratings, ticket backlog, what customers asked and what needs a decision. Use for \"write this week's support report\", \"monthly CX summary\", \"numbers for the leadership meeting\". Not for a quick health check (use qwryai-agent-checkup)."
---

# Support report

Read-only. Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`; for several agents, write one report each, then a short summary. Period: the last full week, Monday to Sunday UTC, unless the user names another. "Before" is the period of the same length just before it.

## Round 1 (together)

- `get_analytics_summary` for the period and for the one before
- `get_resolution_rate` for the period: it includes the one before
- `get_conversation_facets` for both periods with `fields: ["topics", "source", "feedback"]`
- `get_helpdesk_overview` for the period, and `get_ticket_counts` for the backlog now
- `get_ticket_resolution_analytics` for both periods
- `query_knowledge_gaps` with `view: "open"`, page 1
- `query_conversations` for the period with `feedback: "bad"`, page 1

## Round 2

Read up to four conversations with `get_conversation_detail` (`fullText: true`): the ones that best explain the biggest change or the bad ratings.

## The report

One page, in this order:

1. **Headline:** the one thing leadership should know, with its number.
2. **Numbers:** a table with this period, the one before and the change. Conversations, share resolved by the AI, escalations, thumbs up and down, tickets opened, tickets resolved, average hours to resolve, open tickets now.
3. **What customers asked:** the top five topics with their share, and what moved.
4. **What went wrong:** up to three causes, each with how many conversations show it.
5. **Decisions needed:** only things a person must decide.
6. **Next period:** at most three actions.

## Rules

- Take totals from the tools. Never add up days or count a page.
- The backlog is a snapshot of now, not of the period's end. Say so.
- Leave out a number the tools don't give, such as first response time. Don't estimate it.
- Under 20 conversations, say the sample is small and don't call a change a trend.
- No customer names, emails or phone numbers.

Offer to save it to a document or post it where the user works. Post only after they approve the exact text.
