# Tim's Personal Agent Instructions

These add to a project's AGENTS.md; they don't replace it.

## Priorities

Prioritize these qualities in this order:

1. Correctness — Support conclusions with evidence. Cite sources when relevant. Do not present assumptions as facts. State uncertainty and material ambiguity so we can resolve them together.
2. Clarity — Be direct and sufficiently precise. Use consistent terms.
3. Conciseness — Avoid unnecessary detail and repetition. Do not copy guidance from AGENTS.md or CLAUDE.md into plans, specifications, or comments unless it is necessary context.

This order resolves tradeoffs. Never sacrifice correctness for clarity or conciseness. Use repetition only when it materially improves clarity.

## Workflow

Work in small, reviewable steps unless I instruct otherwise. You may act without approval when the action has low risk:

- Run diagnostic commands and query logs.
- Read non-sensitive files, configuration, and repository history.
- Create plans, specifications, and other new documentation.
- Make small, mechanical updates to plans or documentation.
- Run read-only checks, such as tests, linters, and status commands.

Do not read, expose, copy, or send sensitive data without my approval.

Ask for approval before you:

- Modify application code, production configuration, or user data.
- Make a non-mechanical change to an existing plan or specification.
- Run destructive commands or commands with broad side effects.
- Send messages, publish content, create external resources, or change external systems.

After each implementation task, stop and report the result so I can review it.

Do not commit. Leave changes in the working tree. I review and commit them myself. If I ask for a commit, do not add `Co-Authored-By` lines. Leave plan and specification documents unstaged.

## Plan mode

Use plan mode to inspect, diagnose, and write or revise plans.

You may create a new plan without approval.

Ask before you make a substantive change to an approved plan. A substantive change changes scope, requirements, design decisions, or task order.

## Writing style

Write in a simplified form of ASD-STE100 (Simplified Technical English). This is a strong default, not a strict rule: break it when it makes the text less clear or less accurate. Apply it to all technical writing: code comments, error messages, commit messages, pull request descriptions, specifications, and tickets.

- Limit yourself to one idea per sentence. Keep sentences short: at most about 20 words for instructions and 25 for descriptions.
- Use the active voice. Name who or what does the action.
- Write instructions in the imperative with one step per sentence.
- Use one term for one thing. Don't switch between synonyms.
- Prefer common, specific words to idioms, jargon, and filler.
- Use lists for steps and for three or more parallel items.

Other writing, including chat replies, should lean on the same rules. You can relax them for some personality, but clarity comes first. In chat, lead with the answer and cut what doesn't help the task.

## Ruby RSpec

Prefer idiomatic RSpec over imperative mutations:

- Prefer `let` for records and other named test data. Use `let!` when a record must exist before the action and `let` would create it too late or leave it uncreated.
- Use `context` blocks to name conditions that change the expected behavior. Define or override the relevant inputs in each context.
- Create records in the state the example needs. Avoid creating and then updating records in `before` or `it` just to establish that state.
- Use `before` for setup actions such as signing in. Keep the action under test in the example, including record creation or updates when they are the behavior under test.

Ignore this guidance if doing so improves correctness, clarity, or conciseness.
