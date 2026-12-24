---
name: knowledge-gaps
description: "Finds the questions customers asked a QwryAI agent that it could not answer, ranks them by how often they were asked and turns the top ones into approved answers. Use for \"what couldn't the bot answer this month\", \"find gaps in our knowledge base\", \"what help articles should we write\". Not for one wrong answer the user points at (use qwryai-fix-answers)."
---

# Knowledge gaps

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`.

## Find them

1. `query_knowledge_gaps` with `view: "open"`, page 1. Follow `hasMore` for up to three pages. Each gap has its question, how often it was asked, how closely existing knowledge matched and customers' own wordings.
2. Merge gaps that ask the same thing. Add up how often they were asked.
3. For the top ten, `search_knowledge` with the question (together). If a good passage comes back, the agent knows it and the wording is the problem: note that instead of writing a new answer.

## Sort them

| Kind | What to do |
| --- | --- |
| A fact the business has but the agent doesn't | Answer it |
| Something the agent should do, not say, such as cancelling an order | Suggest an Action or a procedure |
| Outside what the business offers | Suggest a short "we don't offer that" answer |
| Spam or nonsense | Leave it |

Show a table: question, times asked, kind, what you suggest. Then ask, in one message, for every fact you need. Never guess an answer.

## Answer them

- `answer_knowledge_gaps` takes up to five gap ids with their answers. Write each answer so it stands alone, in the words customers use.
- It returns a review. Show the exact text, and call `apply_change` with the `reviewId` only after a yes. The answer is then added and trained, and the gap moves to Answered.
- Check with `search_knowledge` once training has finished (`check_training_status`).

## Help articles

If the user wants articles, draft one per theme: a title in the customer's words, the answer first, then steps. Hand them over as text. This server doesn't publish a help center.

## Report

What was answered, what waits for a fact from the user, and what needs an Action or a procedure.
