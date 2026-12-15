{
  inputs,
  self,
  ...
}:
{
  imports = [
    inputs.devshell.flakeModule
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    { system, pkgs, ... }:
    {
      # Build every skill package in `nix flake check`, so a skill that
      # fails to build (bad frontmatter, colliding install names) fails
      # CI, not just evaluation.
      checks = self.packages.${system};

      # `nix fmt` runs nixfmt over `.nix`, yamlfmt over `.yaml` / `.yml`,
      # and markdown-sentence-per-line over `.md`; the module also surfaces
      # a `checks.${system}.treefmt` so `nix flake check` fails on any
      # unformatted file.
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          nixfmt.enable = true;
          yamlfmt.enable = true;
        };
        settings.formatter.markdown-sentence-per-line = {
          command = pkgs.lib.getExe inputs.document-skills.packages.${system}.markdown-sentence-per-line;
          includes = [ "*.md" ];
        };
      };

      devshells.default = {
        name = "agent-output-skills";
        motd = ''
          {bold}{14}🚀 Entering agent-output-skills dev shell{reset}
          Run {bold}menu{reset} to list available commands.
        '';
        commands = [
          # ci
          {
            name = "check";
            category = "ci";
            help = "Run all flake checks";
            command = "nix flake check";
          }

          # dev
          {
            name = "fmt";
            category = "dev";
            help = "Format all tracked files";
            command = "nix fmt";
          }

          # maintenance
          {
            name = "update-flake";
            category = "maintenance";
            help = "Update flake.lock inputs";
            command = "nix flake update";
          }
        ];
      };
    };
}
