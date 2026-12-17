# agent-output-skills

Coding-agent skills for the shape of an agent's output in isolation, packaged as a Nix flake.
Each skill is a directory under `skills/` with a `SKILL.md`, built into packages by agent-skills-nix; [README.md](README.md) lists them.

## Build and test

- `nix flake check`: build every skill package, verify formatting, validate `.agents/skills.yaml`, and run `agent-skills-nix` mechanical skill checks (`skill-shipped-links`, `skill-budget`, `skill-scripts`, `skill-public-leak`).
- `nix fmt`: format `*.nix` with `nixfmt`.
- `nix flake update`: update flake inputs and rewrite `flake.lock`.
- `nix develop`: enter the dev shell (`nixfmt` on `PATH`).

Project AI skills are declared in `.agents/skills.yaml` (`skill-collections` family); run `nix run github:nhooey/agent-skills-nix#reconcile` to sync them into `.agents/skills/`.
