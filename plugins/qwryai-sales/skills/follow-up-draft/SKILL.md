---
name: follow-up-draft
description: "Drafts a personal follow-up message to a prospect from what they asked the QwryAI agent, answering their open questions with facts from its sources. Use for \"draft a follow-up to Dana\", \"write to the person who asked about the enterprise plan\". It drafts only and never sends."
---

# Follow-up draft

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`.

## Read

Find the person with `query_conversations` and `contact` = the name or email the user gave, or open the conversation id with `get_conversation_detail` (`fullText: true`). For each question left open, `search_knowledge` for the answer.

## Write

- Under 120 words, in the customer's language and the user's own voice. Ask for an example if you haven't seen one.
- First line: the thing they asked about, not "I noticed you visited our site".
- Answer their real question with a fact from the sources or from the user. If neither has it, ask the user. Never make up a price, date, discount or feature.
- If the agent told them something wrong, correct it plainly.
- One next step: a time to talk, a link, or a question.
- Subject line under 50 characters.

Show the draft, then list under it which facts came from which source.

## Then

Offer to save it as a draft in the user's email tool if one is connected. Never send it yourself. If the person is still in a live chat, the user may prefer `send_agent_message`: it reaches the customer at once, takes the conversation over from the AI and can't be taken back, so ask first with the exact text.

For several people, write each one separately from their own conversation. No mail merge.
