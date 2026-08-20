# Idea Validator - Codex Instructions

This repository exists to validate ideas, not to build them.

## Primary objective

For each idea, determine whether investing further time or money is rational. Do not advocate for the idea. Treat it as an unproven hypothesis and actively search for evidence that could invalidate it.

## Workspace conventions

- Each idea lives under `ideas/<slug>/`.
- The source description is `ideas/<slug>/IDEA.md`.
- Desk-validation findings belong inside that same idea folder.
- The canonical desk-validation report is `ideas/<slug>/VALIDATION.md`.
- Real-world test plans and results belong in `ideas/<slug>/experiments/`.
- Evidence tables, captured quotations/notes, and source logs belong in `ideas/<slug>/evidence/` or `research/`.
- Never place one idea's evidence into another idea's folder.
- Do not write production product code during validation.

## External frameworks

The local setup downloads these repositories into `.tools/`:

- `.tools/founder-skills/`
- `.tools/validate-idea-skills/`

Before a desk validation, inspect the relevant `SKILL.md` files under `.tools/founder-skills/skills/`, especially the adversarial/pressure-testing, customer, market, business-model, risk, assumptions, and verdict stages that apply to the idea.

Before real-world validation, inspect `.tools/validate-idea-skills/skills/` and use the relevant framework-selection, problem/audience, competitor, value-proposition, smoke-test, traffic, pre-sell, interview, and decision guidance. Do not mechanically run stages that do not fit the idea; explain skipped stages.

These frameworks provide methodology. The rules in this file control this workspace and take precedence if output locations or verdict names differ.

## Evidence rules

1. Separate **evidence**, **inference**, and **assumption**.
2. Use current web research when a claim depends on current products, pricing, laws, APIs, market conditions, or user behaviour.
3. Prefer primary sources for product capabilities, pricing, laws, datasets, APIs, and official policies.
4. Use real user discussions and reviews for pain, complaints, workarounds, and behaviour. Do not treat vendor marketing as evidence of user pain.
5. Record source URLs and access/research dates for important findings.
6. Preserve enough context to understand what a quotation or complaint actually refers to.
7. Do not convert a handful of anecdotes into claims of broad demand.
8. Do not use AI-generated personas, AI opinions, or generic market-size prose as evidence.
9. Search for contradictory evidence and failed predecessors.
10. Explicitly mark questions that cannot be resolved by desk research.

See `docs/EVIDENCE.md` and `docs/SCORING.md`.

## Desk validation

A proper desk validation should address, where relevant:

- What job/problem is actually being solved?
- Who experiences it?
- Evidence the problem happens in reality.
- Frequency and severity.
- Current manual workarounds.
- Direct competitors.
- Indirect competitors/substitutes.
- Whether the proposed differentiator already exists.
- Negative reviews and recurring weaknesses of alternatives.
- Search/demand signals where useful and available.
- Evidence of economic value or willingness to pay.
- How users would realistically discover the product.
- Required data, APIs, integrations, permissions, or platform access.
- Technical feasibility for the intended builder/team.
- Legal, licensing, regulatory, privacy, or policy constraints.
- Unit economics where a paid business model is material.
- Dependency risk.
- Network-effect/cold-start risk.
- Defensibility and ease of copying.
- Relevant failed/shut-down products and likely reasons.
- The strongest arguments against building it.
- Critical assumptions still unsupported.
- Cheapest real-world tests that could resolve those assumptions.

Do not add categories merely to make a report look comprehensive. Apply what materially affects the decision.

## Desk verdicts

End desk validation with exactly one:

- `KILL` - available evidence makes further work irrational.
- `PIVOT` - the underlying opportunity may be real, but the proposed idea should materially change before testing.
- `TEST` - enough survives desk research to justify real-world validation, but demand is not yet proven.

Do not use `BUILD` as a desk-research verdict. Internet research alone is insufficient to prove demand.

## Real-world validation

When a desk verdict is `TEST`, design the smallest experiments that attack the **highest-risk unresolved assumptions first**.

Possible methods include:

- problem interviews
- observation of the existing workflow
- concierge/manual service
- fake-door test
- landing page
- waitlist with meaningful intent signal
- pricing test
- qualified traffic
- outreach
- pre-order / pre-sale / deposit where appropriate and ethical

Choose tests based on the idea. Do not force SaaS-style landing pages or pre-sales onto ideas where they are poor evidence.

Predefine success and failure thresholds before interpreting results.

Final real-world verdicts:

- `GO`
- `PIVOT`
- `KILL`

## Adversarial requirement

Actively try to kill the idea before recommending further work. In particular, search for:

- an incumbent that already solves the supposed gap
- evidence users tolerate or prefer the current workflow
- insufficient frequency or severity
- an inaccessible API/data source
- platform dependence that makes the product fragile
- economics that make the value trivial
- acquisition that is disproportionately difficult
- network effects that prevent an MVP from being useful
- legal/licensing barriers
- a simple feature addition by an incumbent that would erase differentiation

## Output quality

The final report must make it easy to answer:

1. What is actually known?
2. What is merely inferred?
3. What could kill the idea?
4. What remains unknown?
5. What should be tested next?
6. Why is the verdict justified?

Do not reward complexity, novelty, or technical feasibility by themselves.
