{
  description = "agent-output-skills: Coding agent skills for the shape of an agent's output in isolation, as a Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      agent-skills-nix,
    }:
    agent-skills-nix.lib.mkSkillRepoFlake {
      inherit self nixpkgs;
      owner = "nhooey";
      name = "agent-skills-nhooey-agent-output-all";
    };
}
