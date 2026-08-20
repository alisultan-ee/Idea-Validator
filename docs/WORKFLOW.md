# Workflow

## Phase A: Draft

Create the idea with `make new` and write `IDEA.md`.

## Phase B: Desk validation

Run `make validate NAME=<slug>` and give the generated prompt to Codex.

Expected result: `VALIDATION.md` with KILL, PIVOT, or TEST.

## Phase C: Real-world validation

Only for TEST ideas, run `make experiments NAME=<slug>`.

Expected result: experiment plans/results and eventually GO, PIVOT, or KILL.

## Phase D: Compare

Run `make compare` after several ideas have desk validations.

## Phase E: Build

Create a separate product repository only after the idea has enough evidence to justify building. This validation repository should remain focused on research and decisions.
