# External validation frameworks

The workspace downloads these into `.tools/` with `make setup`.

## founder-skills

Repository: https://github.com/SanketSapkal/founder-skills

Role in this workspace: adversarial desk research and business pressure-testing. Its methodology includes pressure testing, customer/market analysis, business modelling, risks, assumptions, and verdict synthesis.

The upstream project supports Codex. This workspace intentionally does **not** run its `setup --codex` against the repo root because that command generates an `AGENTS.md`; this repository already contains a custom `AGENTS.md` that coordinates both frameworks.

Codex is instead instructed to read the relevant `SKILL.md` files directly from `.tools/founder-skills/skills/`.

## validate-idea-skills

Repository: https://github.com/elcodabra/validate-idea-skills

Role in this workspace: real-world validation after an idea survives desk research. Its methodology covers framework selection, problem/audience validation, competitor analysis, value proposition, smoke tests, traffic, pre-selling, and a final decision gate.

Codex is instructed to read the relevant `SKILL.md` files directly from `.tools/validate-idea-skills/skills/`.

## Why the tools are downloaded instead of bundled

- avoids committing third-party repositories into your own repo
- keeps their licenses and histories separate
- makes updates one command: `make update`
- records the exact installed commit with `make status`
- keeps the main repository small and understandable
