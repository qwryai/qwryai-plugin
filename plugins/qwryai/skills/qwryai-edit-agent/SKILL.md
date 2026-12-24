---
name: qwryai-edit-agent
description: Change a QwryAI agent's tone, rules, greeting, suggested messages, model or chat widget look, showing the before and after and applying only what the user approves. Use for "make it friendlier", "never discuss competitors", "change the welcome message", "use a different model", "make the widget dark". Not for teaching facts (use qwryai-teach-agent).
---

# Edit the agent

Every tool here comes from the QwryAI MCP server. Resolve the agent with `list_agents` and pass its `id` as `chatbotId`; ask if there are several.

## Read first (together)

- `agent_configuration` — model, temperature, citations, language, and the agent's `updatedAt`
- `get_chat_interface` — display name, welcome messages, suggested messages, placeholder, styles and per-channel instructions, with its `updatedAt`
- `agent_instructions` for each field the request touches: `systemPrompt` (main instructions), `behaviorSystemPrompt`, `guardrails`, `requiredDisclaimers`. Start at offset 0 and follow `nextOffset` until it is null, passing `contentHash` as `expectedContentHash`.

## Which tool

| Request | Tool |
| --- | --- |
| Tone, rules, what to do or avoid | `update_instructions` (`systemPrompt`, `guardrails`, ...) |
| Different behaviour on one channel (WhatsApp, Slack, email, ...) | `update_instructions` with `channel_specific_instructions` |
| Greeting, suggested messages, display name, placeholder | `update_chat_interface` |
| Colours, theme, position, footer, feedback buttons, attachments, voice | `update_styles` |
| Model, temperature, max tokens, citations | `update_model` (read `list_available_models` only when changing the model, and copy an exact value) |

## Rules for every change

- Pass the `updatedAt` you just read as `expectedUpdatedAt`. If the change is rejected as stale, read again and redo it; never reuse an old value.
- Send only the fields the user asked to change, each with its complete new value. Instructions are replaced whole: keep every rule the user didn't mention word for word, and change only the lines the request is about.
- Show the changed lines before and after. Never rewrite the user's whole prompt in your own style.
- The tool returns a review with a `reviewId`; call `apply_change` with it only after the user approves that review. Several independent reviews can be shown together, each approved on its own.

## Verify

- Read the setting again after applying and report what it now says: the apply result alone doesn't show it.
- For a tone or rule change, offer a test chat: `create_conversation`, then `send_message` with a question that exercises the change. Say first that it uses credits and shows up in the agent's conversations.

## Watch out

- An empty channel instruction is not the same as none: `instructions: null` makes the channel use the main instructions again.
- `suggestedMessages: null` restores the default; `[]` stores no suggestions.
- If the user wants something no tool covers (a channel connection, integrations, actions or procedures), say where it lives in the QwryAI dashboard; `search_documentation` finds the right guide.
