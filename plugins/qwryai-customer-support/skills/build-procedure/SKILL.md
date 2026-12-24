---
name: build-procedure
description: "Writes a QwryAI procedure, the step-by-step way an agent handles one kind of case such as a refund, a damaged item or a cancellation, from the team's policy and real conversations. Use for \"build a refund flow\", \"make the bot follow these steps for damaged items\", \"ask for the order number before handing over\". Not for a tone or rule change (use qwryai-edit-agent)."
---

# Build a procedure

Every tool comes from the QwryAI MCP server. Resolve the agent with `list_agents`.

## Read first (together)

- `get_procedure_context`: the Actions and contact details steps can use, and the rules for steps
- `automation_drafts` with `kind: "playbook"`: is there already one for this case? Then change it instead
- `list_procedure_templates`: a template that is close
- `search_conversations` with the case's words, last 60 days. Read three to five with `get_conversation_detail` to see what customers say and where it goes wrong

## Agree on the case

Ask only for what you can't read: when it starts, what to ask the customer, the limits (days, amounts, countries), what a person must decide, and what to say at the end. Never invent a limit.

## Write the steps

- One thing per step: ask, confirm, tell, or run one Action.
- What applies only sometimes goes in a branch with its condition, and "otherwise" for the rest.
- An Action has to exist and be ready before a step can use it. If it's missing, say which one, and whether to build it first (`list_action_catalog`, `build_action`).
- Anything that needs judgement ends with a handoff to a person.
- 15 steps at most. If it needs more, it is two procedures.

Show the whole procedure in plain words before saving: when it starts, then the numbered steps.

## Save and publish

1. `create_procedure`, or `update_procedure` with all steps. It returns a review; apply it with `apply_change` after a yes. It is a draft now.
2. `show_pending_changes`, tell the user what will go live, then `publish_draft` with only this procedure's key. That is a second review with its own approval.
3. Read it back with `get_automation_detail`.

## Check

Offer a test chat for the normal case and one for the main branch. Say first that it uses credits and shows up in the agent's conversations. After a week, `get_procedure_analytics` shows how its runs ended. A finished run is not proof that the customer was happy.
