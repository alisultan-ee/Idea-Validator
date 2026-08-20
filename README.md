# Idea Validator

A reusable VS Code + Codex workspace for pressure-testing product and business ideas before spending time building them.

The workspace keeps every idea in its own folder, uses an adversarial research process, and separates **desk validation** from **real-world validation**. It integrates two external validation frameworks without committing their source into your repository:

- `founder-skills` for adversarial idea interrogation and business analysis.
- `validate-idea-skills` for real-world validation such as interviews, smoke tests, traffic tests, and pre-selling.

The workspace itself is the orchestration layer. Codex follows `AGENTS.md` and reads the relevant framework files from `.tools/` when needed.

## Quick start

Open the **repository root** in VS Code, then use the integrated terminal.

### 1. One-time setup

```bash
make setup
```

This downloads the validation frameworks into `.tools/`. That directory is ignored by Git.

Check that everything is available:

```bash
make doctor
```

### 2. Create an idea

Interactive:

```bash
make new
```

Or directly:

```bash
make new NAME=parkeerwijzer TITLE="ParkeerWijzer"
```

This creates:

```text
ideas/parkeerwijzer/
├── IDEA.md
├── STATUS.md
├── evidence/
├── research/
├── experiments/
└── outputs/
```

Write the idea in `IDEA.md`. The template is intentionally short. Give enough detail to understand the problem, intended solution, users, and any constraints you already know.

### 3. Validate it with Codex

```bash
make validate NAME=parkeerwijzer
```

This creates a ready-to-use Codex task at:

```text
.validator/current-prompt.md
```

It also copies the prompt to your clipboard when `wl-copy`, `xclip`, or `xsel` is available.

In the Codex VS Code extension, paste the prompt and run it from the **repo root**. Codex will read `AGENTS.md`, the idea, and the installed frameworks.

The main result is written to:

```text
ideas/parkeerwijzer/VALIDATION.md
```

Supporting research goes inside that idea's folder.

### 4. Only if the idea survives desk validation

If the desk-research verdict is `TEST`, prepare the real-world validation phase:

```bash
make experiments NAME=parkeerwijzer
```

Give the generated task to Codex. This phase should design or run the cheapest tests needed to answer the remaining uncertainties, such as interviews, a landing page, a smoke test, qualified traffic, or pre-selling.

The purpose is to move from **internet evidence** to **actual user behaviour**.

## Everyday commands

```bash
make help
make new
make list
make open NAME=parkeerwijzer
make validate NAME=parkeerwijzer
make experiments NAME=parkeerwijzer
make compare
make discover
make update
make status
```

You can also run the same commands from **Terminal → Run Task** in VS Code. The included `.vscode/tasks.json` asks for the required idea name when necessary.

## Validation flow

```text
IDEA.md
   │
   ▼
Adversarial desk validation
   │
   ├── problem evidence
   ├── alternatives and competitors
   ├── user complaints and workarounds
   ├── demand and economic value
   ├── feasibility / APIs / data / legal
   ├── distribution
   ├── dependency and network-effect risk
   └── attempt to kill the idea
   │
   ▼
KILL / PIVOT / TEST
             │
             └── TEST
                  │
                  ▼
          Real-world validation
                  │
          interviews / smoke test /
          landing page / traffic /
          pre-sale where appropriate
                  │
                  ▼
             GO / PIVOT / KILL
                  │
                  └── GO → build
```

## Repository structure

```text
idea-validator/
├── AGENTS.md                  Codex's standing instructions
├── Makefile                   Main interface
├── README.md
├── ideas/                     One folder per idea
├── templates/                 Files used when creating ideas
├── prompts/                   Reusable Codex task templates
├── docs/                      Validation methodology/reference
├── scripts/                   Commands called by Make
├── discovery/                 Optional opportunity-discovery outputs
├── .validator/                Generated temporary prompts
├── .vscode/                   VS Code tasks/settings
└── .tools/                    Downloaded frameworks, gitignored
```

## Idea folders

Do not create a new GitHub repository for every idea. Keep them all under `ideas/` so they can later be compared using the same methodology.

Example:

```text
ideas/
├── parkeerwijzer/
│   ├── IDEA.md
│   ├── STATUS.md
│   ├── VALIDATION.md
│   ├── evidence/
│   ├── research/
│   ├── experiments/
│   └── outputs/
├── book-translator/
│   └── ...
└── another-idea/
    └── ...
```

## Compare ideas

After several ideas have validation reports:

```bash
make compare
```

The generated Codex task compares the underlying evidence rather than simply averaging arbitrary scores.

## Discover ideas

The workspace can also be used for evidence-first opportunity discovery:

```bash
make discover
```

This instructs Codex to search for repeated problems, costly workarounds, fragmented workflows, underserved local markets, and cross-country product gaps. Discovered ideas should still go through the normal validation pipeline before being treated as promising.

## Updating the frameworks

```bash
make update
```

To see the exact commits currently installed:

```bash
make status
```

## Important rule

A persuasive AI report is not market validation.

The desk-research phase decides whether an idea is worth **testing**. The real-world phase determines whether actual users provide enough evidence to justify **building**.
