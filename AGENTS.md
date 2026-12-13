# agent-output-skills

Coding-agent skills for the shape of an agent's output in isolation, packaged as a Nix flake.
Each skill is a directory under `skills/` with a `SKILL.md`, built into packages by agent-skills-nix; [README.md](README.md) lists them.

## Build and test

Run `nix develop` to enter the dev shell, and run `menu` to list its commands:

- `check`: build every skill package and check that every file is formatted.
- `fmt`: format `*.nix` with nixfmt and `*.md` / `*.yaml` with prettier.
- `update-flake`: update every flake input and rewrite `flake.lock`.

Project AI skills are declared in `.agents/skills.yaml` (`skill-collections` family); run `nix run github:nhooey/agent-skills-nix#reconcile` to sync them into `.agents/skills/`.
