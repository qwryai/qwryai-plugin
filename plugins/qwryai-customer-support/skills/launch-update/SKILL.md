---
name: launch-update
description: "Prepares a QwryAI agent for a product launch or release from release notes, a changelog, a pull request or an announcement: adds what is new, corrects answers the launch makes wrong and finds customers who asked for it. Use for \"we ship this on Tuesday, get the bot ready\", \"update the agent from these release notes\". Not for a policy change (use policy-change)."
---

# Launch update

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`.

## Read the launch

Read the notes, pull request or page with your own tools. List only what a customer would notice: what is new, who gets it, from when, what it costs, what it replaces, known limits. Drop internal work. Ask about anything unclear, above all the date, the price and who gets it.

## What the agent says now (together)

- `search_knowledge` with three to five questions customers will ask about it.
- `search_knowledge` with "do you support ..." for the same feature, to find answers the launch makes wrong.
- `search_conversations` with the feature's name and its common other names, `sender: "customer"`, last 90 days: who asked for it and in which words. This is a literal text match, so try more than one word.
- `query_knowledge_gaps` with `view: "open"`: gaps this launch closes.

## Prepare

1. **New answers:** `add_qna_pairs`, up to three pairs per call, in the customers' wording. Cover what it is, how to turn it on, who gets it, the price if public, and its limits.
2. **Longer guide:** `upload_text_source`, one topic per source.
3. **Wrong answers:** `update_source_content` on the source that says "we don't support that".
4. **Gaps it closes:** `answer_knowledge_gaps`.

Every one is a review. Show the exact text and apply it with `apply_change` after a yes. If the launch hasn't happened yet, keep the drafts as text and prepare the reviews on the day, because a review expires after 15 minutes.

## Check

When training has finished, ask `search_knowledge` the same questions again.

## Report

What was added, what was corrected, what is still training, and how many conversations asked for this feature, with their ids so the team can follow up. Don't message those customers yourself.
