---
name: buying-signals
description: "Finds visitors who showed buying intent in a QwryAI agent's conversations, such as pricing, demo, integration, security or switching questions, and ranks them with the evidence. Use for \"who looked ready to buy this week\", \"any hot conversations\", \"which visitors asked about pricing\". Not for wrong sales answers (use objections)."
---

# Buying signals

Read-only. Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`. Window: the last 7 days unless the user names one.

## Find them (together)

- `search_conversations` with `sender: "customer"`, once for each: "price", "demo", "quote", "trial", "integrate", "switch", "contract", "team". Search is a literal text match: swap in the business's own words and the customers' language.
- `get_conversation_facets` for the window with `fields: ["topics", "source"]`

Merge the results. For the 15 with the most matches, read the conversation with `get_conversation_detail`.

## Rank them

| Rank | Signs |
| --- | --- |
| Hot | Asked how to buy, for a demo or quote, gave a date or a budget, or came back to ask again |
| Warm | Compared plans, asked about their exact use, their tools or their team size |
| Cold | General price question, or a customer who already bought |

An existing customer with a support question is not a lead. Leave them out.

## Report

A table, hottest first: conversation id, channel, what they want in one line, the sentence that shows it, whether they left contact details, and the next step.

Then two lines: how many asked but left no contact details, and at which point they stopped.

## Watch out

- Conversation lists don't name the customer. Only give a name or email that appears in the conversation, and only when the user needs it to follow up.
- This server doesn't list captured leads. They are in the QwryAI dashboard; say so if the user expects the full list.
- `search_conversations` covers the 2000 most recent conversations in the range and reports its coverage.

Offer next: prepare a call (call-prep) or draft a follow-up (follow-up-draft).
