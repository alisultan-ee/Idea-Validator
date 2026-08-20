Continue validation of the idea in `{{IDEA_PATH}}`.

Read `AGENTS.md`, `{{IDEA_DIR}}/VALIDATION.md`, and all relevant prior evidence. Confirm that the desk verdict is `TEST`. If it is not, do not pretend the idea passed; explain the mismatch in the experiment plan.

Inspect the relevant methodology files under `.tools/validate-idea-skills/skills/` before designing the next phase.

The goal is to replace the most important remaining assumptions with real behavioural evidence. Do not build production product code.

Identify the unresolved assumptions with the greatest ability to kill the idea. For each, choose the cheapest valid experiment that can meaningfully test it. Suitable experiments may include interviews, observing the existing workflow, concierge tests, landing pages, smoke tests, qualified traffic, pricing tests, outreach, or pre-sales where appropriate.

Do not mechanically force every framework step onto the idea. Explain why each chosen test produces meaningful evidence and why skipped methods are unnecessary or inappropriate.

For every experiment define before execution:

- hypothesis
- assumption being tested
- target participants/users
- recruitment/source
- exact procedure
- success threshold
- failure threshold
- ambiguous result handling
- expected cost/time/effort
- evidence to record
- next decision for each outcome

Store plans and results under `{{IDEA_DIR}}/experiments/`.

When sufficient real-world evidence exists, create or update `{{IDEA_DIR}}/FINAL-VERDICT.md` with one final verdict:

- GO
- PIVOT
- KILL

Do not issue GO from desk research alone.
