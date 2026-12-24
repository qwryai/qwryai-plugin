---
name: bug-cluster
description: "Groups QwryAI conversations and help desk tickets about the same bug or product problem into one evidenced issue for the product team, and drafts replies for when the fix ships. Use for \"are several people hitting this\", \"turn these tickets into one bug\", \"who reported the checkout error\". QwryAI conversations and tickets only."
---

# Bug cluster

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`. Window: the last 30 days unless the user names one.

## Collect

Search is a literal text match, so use three to six words customers would type: the error text, the feature's name, "not working", "stuck", "blank".

- `search_conversations` with each word, `sender: "customer"` (together)
- `search_tickets` with each word (together)
- `query_conversations` with `feedback: "bad"` for the window, page 1

Drop duplicates: a ticket often comes from one of the conversations. Read up to eight with `get_conversation_detail` or `get_ticket_detail`.

## Decide what belongs together

The same problem means the same thing fails in the same place. The same feature with different failures is two issues. Leave out questions, wrong answers by the AI (use qwryai-fix-answers) and one person's own settings.

## Write the issue

- **Title:** what fails, where
- **Customers affected:** number of different conversations and tickets, first and last date
- **What happens**, and what should happen
- **Steps to reproduce**, only if customers described them
- **Seen with:** channel, device, browser, plan, only where stated
- **Workaround**, if one worked
- **Evidence:** ticket numbers and conversation ids, with short quotes without names or contact details

Mark anything you concluded yourself as "likely". If the user has a tracker connected (Linear, Jira, GitHub), offer to create the issue there. Create it only after they approve the text.

## Afterwards

- Offer a note on each conversation behind it with `add_internal_note`: the issue's link and the workaround. Customers never see it. Get one approval for the note's text and the list.
- When the fix ships, draft one short reply per customer in their language. Replies to tickets are sent from the QwryAI dashboard. A reply in a live conversation can go with `send_agent_message`, one approval per message.
