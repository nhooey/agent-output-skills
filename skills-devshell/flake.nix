{
  description = "agent-output-skills dev-shell skill set — an isolated sub-flake invoked at RUNTIME by the root devShell, never a root input. The skill source (agent-skills-nixpkgs' skill-collections combination) lives only in THIS flake's lock, so the root agent-output-skills stays a leaf with zero skill inputs and transitive consumers never drag the skill mesh in.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default";

    # The builder lib. agent-skills-nix carries zero skill inputs, so it does
    # not drag the skill mesh into this sub-flake's lock — only the skill
    # source below does.
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # The dev shell's one skill source: agent-skills-nixpkgs' combination for the skill
    # collections family, surfaced through its own subdir flake. It follows
    # the parent `nixpkgs` but NOT `agent-skills-nix`: forcing the
    # combination's transitive sources onto a single pinned builder surfaces
    # an ownerless aggregate-key the strict namespace check rejects.
    # `mkDevshellSkillsFlake` still runs from this flake's
    # `agent-skills-nix.lib`, so the combiner is the pinned rev above.
    agent-skills-nixpkgs-combinations = {
      url = "github:nhooey/agent-skills-nixpkgs?dir=sources/combinations";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # One `mkDevshellSkillsFlake` call: the dev shell's whole skill set as a
  # single combination, surfaced as runnable apps (reconcile / purge / …).
  outputs =
    {
      nixpkgs,
      agent-skills-nix,
      ...
    }@inputs:
    agent-skills-nix.lib.mkDevshellSkillsFlake {
      inherit nixpkgs;
      systems = import inputs.systems;
      name = "agent-output-skills-devshell";
      sources = [
        # The skill collections family's skills. This repository uses no
        # language or tool the rest of its family doesn't, so it adds none.
        { source = inputs.agent-skills-nixpkgs-combinations.combinations.skill-collections; }
      ];
    };
}
