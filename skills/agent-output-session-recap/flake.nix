{
  description = "agent-output-session-recap: Agent-output skill — render the current conversation as an alternating 🗣 / 🤖 dialogue script when the user asks for a session recap";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, agent-skills-nix, ... }:
    agent-skills-nix.lib.mkSkillFlake {
      inherit nixpkgs;
      source = import ../../source.nix;
      skillName = "agent-output-session-recap";
      src = ./.;
    };
}
