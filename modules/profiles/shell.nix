# Command line environment: git, tmux and zsh (system side and user side).
{config, ...}: {
  flake.modules.nixos.shell = {
    imports = with config.flake.modules.nixos; [
      git
      tmux
      zsh
    ];
  };

  flake.modules.homeManager.shell = {
    imports = with config.flake.modules.homeManager; [
      zoxide
      zsh
    ];
  };
}
