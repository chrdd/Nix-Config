# Editors and coding assistants.
{inputs, ...}: {
  flake.modules.nixos = {
    vscodium = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        nixd
        nil
        (vscode-with-extensions.override {
          vscode = vscodium;
          vscodeExtensions = with vscode-extensions;
            [
              jnoortheen.nix-ide
              kamadorueda.alejandra
              mhutchie.git-graph
              ms-python.debugpy
              ms-python.python
              redhat.vscode-yaml
            ]
            ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
              {
                name = "vscode-theme-onedark";
                publisher = "akamud";
                version = "2.3.0";
                sha256 = "sha256-8GGv4L4poTYjdkDwZxgNYajuEmIB5XF1mhJMxO2Ho84=";
              }
              {
                name = "theme-monokai-pro-vscode";
                publisher = "monokai";
                version = "2.0.7";
                sha256 = "sha256-MRFOtadoHlUbyRqm5xYmhuw0LL0qc++gR8g0HWnJJRE=";
              }
            ];
        })
      ];
      nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];
    };

    zed = {pkgs, ...}: {
      environment.systemPackages = [pkgs.zed-editor];
    };
  };

  flake.modules.homeManager = {
    zed = {
      config,
      lib,
      osConfig,
      pkgs,
      ...
    }: {
      options.zed = {
        flakePath = lib.mkOption {
          type = lib.types.str;
          default = "${config.home.homeDirectory}/Nix-Config";
          description = "Local path of this flake, used by nixd for option completion";
        };
        hostName = lib.mkOption {
          type = lib.types.str;
          default = osConfig.networking.hostName;
          description = "nixosConfigurations attribute nixd reads options from";
        };
      };

      config = {
        # CLI linters, available in the shell as well
        fonts.fontconfig.enable = true;
        home.packages = with pkgs; [
          statix
          deadnix
          nerd-fonts.jetbrains-mono
        ];

        programs.zed-editor = {
          enable = true;

          # Written to settings.json as auto_install_extensions
          extensions = ["nix" "ruff" "git-firefly"];

          # Language servers and formatter, on Zed's PATH only
          extraPackages = with pkgs; [
            nixd
            nil
            alejandra
            pyright
            ruff
            yaml-language-server
          ];

          userSettings = {
            buffer_font_family = "JetBrainsMono Nerd Font";
            terminal.font_family = "JetBrainsMono Nerd Font";
            languages = {
              Nix = {
                language_servers = ["nixd" "nil" "..."];
                formatter.external = {
                  command = "alejandra";
                  arguments = ["--quiet" "--"];
                };
                format_on_save = "on";
              };
              Python.language_servers = ["pyright" "ruff" "..."];
            };

            lsp = {
              nixd = {
                binary.path = "nixd";
                settings.nixd = {
                  nixpkgs.expr = "import (builtins.getFlake \"${config.zed.flakePath}\").inputs.nixpkgs { }";
                  formatting.command = ["alejandra"];
                  options.nixos.expr = "(builtins.getFlake \"${config.zed.flakePath}\").nixosConfigurations.${config.zed.hostName}.options";
                };
              };
              nil = {
                binary.path = "nil";
                initialization_options.formatting.command = ["alejandra" "--quiet" "--"];
              };
              pyright.binary = {
                path = "pyright-langserver";
                arguments = ["--stdio"];
              };
              yaml-language-server.binary = {
                path = "yaml-language-server";
                arguments = ["--stdio"];
              };
            };
          };
        };
      };
    };

    # aider talking to the local Ollama server (see modules/services/ollama.nix).
    aider = {pkgs, ...}: {
      home.packages = [
        inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.aider-chat
      ];
      home.sessionVariables.OLLAMA_API_BASE = "http://127.0.0.1:11434";
    };
  };
}
