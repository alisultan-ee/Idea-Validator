# Quick start

Open this repository root in VS Code.

```bash
make setup
make new
```

Fill in the generated `ideas/<name>/IDEA.md`, then:

```bash
make validate NAME=<name>
```

Paste `.validator/current-prompt.md` into Codex in VS Code.

If the report ends in `TEST`:

```bash
make experiments NAME=<name>
```

Useful commands:

```bash
make help
make list
make compare
make discover
make update
make doctor
```
