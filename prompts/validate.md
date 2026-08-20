Validate the idea in `{{IDEA_PATH}}` using the complete validation methodology defined by this repository.

Read `AGENTS.md` first. Then inspect the relevant methodology files in `.tools/founder-skills/skills/`. Use them as research and reasoning guidance without letting them override this repository's evidence rules or output locations.

Treat the idea as unproven and actively try to disprove it.

Do not build the product and do not write production code.

Research the current market deeply enough to make a decision. The investigation must focus on evidence, not generic startup advice. Determine the critical assumptions first, then attack the highest-risk assumptions.

At minimum, investigate when materially relevant:

- real evidence that the problem occurs
- frequency/severity and current user behaviour
- manual workarounds
- direct and indirect alternatives
- competitor functionality, pricing, positioning, and reach
- recurring complaints and negative reviews of existing options
- whether the proposed differentiation already exists
- evidence of demand and measurable economic value
- willingness-to-pay signals where applicable
- distribution and realistic acquisition channels
- technical feasibility
- required APIs, datasets, integrations, platform permissions, and their accessibility
- legal, regulatory, licensing, privacy, and policy constraints
- dependency risks and network effects
- defensibility
- failed or discontinued attempts at similar products
- evidence that contradicts the idea

For factual claims that can change, use current sources. Prefer primary sources for capabilities, pricing, data access, laws and policies. Use real user sources for pain and behaviour.

Save supporting material under `{{IDEA_DIR}}/research/` and `{{IDEA_DIR}}/evidence/` as useful. Keep source URLs traceable.

Create the final report at `{{IDEA_DIR}}/VALIDATION.md` using `templates/VALIDATION.md` as a structural baseline, adapting sections where needed.

Update `{{IDEA_DIR}}/STATUS.md`.

End the desk-validation report with exactly one verdict:

- KILL
- PIVOT
- TEST

`TEST` means the idea deserves real-world validation, not that it should already be built.
