---
name: qwryai-teach-agent
description: Teach a QwryAI agent new or changed facts from the chat, a web page or a document the assistant can open — drafts Q&A and text sources, adds them after approval, trains them and checks the agent uses them. Use for "we now close at 6pm", "train it on this document", "add our new pricing". Not for fixing answers found in conversations (use qwryai-fix-answers) or changing tone (use qwryai-edit-agent).
---

# Teach the agent

Every tool here comes from the QwryAI MCP server. Resolve the agent with `list_agents` and pass its `id` as `chatbotId`; ask if there are several.

## Round 1 (together)

- `search_knowledge` with the fact as a question ("what are your opening hours"): does the agent already know it, or an old value of it? Note the source titles that come back.
- `list_sources` with `search` = two or three likely names ("pricing", "hours", "faq").
- `agent_instructions` with `field: "systemPrompt"`, offset 0: is the fact written in the instructions?
- For a changed fact only: `search_conversations` with `query` = the old value and the last 30 days, to show how often the agent said it.

For a file or document, read it with your own file tools. For a large one, work section by section and say what you covered.

## Drafting rules

- Short facts become Q&As (`add_qna_pairs`, up to 3 pairs per call): a short `name` ("FAQ: store hours"), questions a customer would ask, and an answer that stands alone ("Our store is open 9am to 6pm", not "9 to 6").
- Long guides and policies become text sources (`upload_text_source`, up to 10,000 characters each), one per topic, each with a clear `name` under 100 characters and headings inside. Focused sources retrieve better than one giant source.
- A public web page the agent should follow: `add_url_source` with `mode: "individual"` for one page, `crawl` for a site or `sitemap` for a sitemap URL.
- Skip marketing copy, boilerplate and anything without facts.

## Changed facts

- **In a source:** find it with `search_knowledge` and `list_sources`, read it with `get_source_content` and `read_source_document`, then `update_source_content` with the full corrected document at its current version, keeping everything else word for word.
- **In the instructions:** read `agent_configuration` for `updatedAt`, then `update_instructions` with `expectedUpdatedAt` and the complete new value of that field. Show before and after.
- **On the user's website:** the site has to be fixed first; then the URL source needs retraining.

## Approve and apply

Every change tool prepares a review and returns a `reviewId` with the before and after. Show the user the titles and the full text of what will be added, then call `apply_change` with each `reviewId` only after the user approves that review.

## Train and verify

- A new or edited source isn't live until it is trained. After applying, `check_training_status` on each source; when it needs training, `start_training` with the source id and its current version, and apply that review on approval. Training is queued, so a source can still be processing when you check.
- When training has finished, `search_knowledge` with the test question: the new passage should come first.
- Offer a test chat: `create_conversation`, then `send_message` with one or two test questions. Say first that it uses credits and shows up in the agent's conversations.

## Report

What was added or changed, what is still training, and anything the user still has to fix by hand.
