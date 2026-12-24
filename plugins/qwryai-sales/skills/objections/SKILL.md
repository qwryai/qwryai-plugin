---
name: objections
description: "Finds the sales questions and objections a QwryAI agent handles badly, such as price, competitors, missing features, security or contract terms, and drafts better answers from facts the user gives. Use for \"where is the bot losing sales\", \"what does it say about competitors\", \"improve our pricing answers\"."
---

# Objections

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`. Window: the last 30 days unless the user names one.

## Find them (together)

- `search_conversations` with `sender: "customer"`, once for each: "expensive", "discount", "cheaper", "competitor" and the names the user gives, "contract", "security", "GDPR", "missing". Add the business's own words.
- `query_knowledge_gaps` with `view: "open"`
- `query_conversations` with `feedback: "bad"`, page 1

Read up to ten conversations in full with `get_conversation_detail`.

## Judge each answer

| Result | Meaning |
| --- | --- |
| Good | Correct, direct, and gave a next step |
| Weak | Correct, but vague, too long or without a next step |
| Wrong | Says something the sources don't support. Check with `search_knowledge` |
| Over-promised | Offered a discount, date or feature nobody approved |
| No answer | "I don't know", or a handoff that wasn't needed |

Show a table: objection, how often, result, one short quote of the agent's answer. Put wrong and over-promised first: those cost trust.

## Fix

Ask the user for the facts and the position on each: price reasons, what may be offered, how to talk about competitors, what is on the roadmap in public. Then draft:

- `add_qna_pairs` for a new answer, or `answer_knowledge_gaps` for an open gap
- `update_source_content` when a source is wrong
- `update_instructions` for a rule such as "never offer a discount". Send the complete text of that field, changing only this rule

Say only true things about competitors, and only what the user gave you. Each change is a review: show the exact text, and call `apply_change` after a yes. Then `check_training_status`, and ask `search_knowledge` the question again.

## Report

What was fixed, what waits for the user, and which objections are about the product, not the answer.
