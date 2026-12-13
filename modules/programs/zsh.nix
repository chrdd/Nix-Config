{
  flake.modules.nixos = {
    zsh = {pkgs, ...}: {
      programs.zsh = {
        enable = true;
        autosuggestions.enable = true;
        enableCompletion = true;
        syntaxHighlighting.enable = true;
        ohMyZsh = {
          enable = true;
          plugins = ["git"];
          theme = "eastwood";
        };
      };
      users.defaultUserShell = pkgs.zsh;
    };

    zsh-extras = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        oh-my-zsh
        starship
        zsh-completions
        zsh-powerlevel10k
        zsh-syntax-highlighting
      ];
    };
  };

  flake.modules.homeManager.zsh = {config, ...}: {
    programs.zsh = {
      enable = true;

      # compinit, autosuggestions, syntax highlighting and oh-my-zsh already
      # come from the system module (nixos zsh aspect). Leaving completion
      # on here would run compinit a second time and slow down shell startup.
      enableCompletion = false;

      # bindkey -e
      defaultKeymap = "emacs";

      # Same file as before, so your existing history carries over
      history = {
        path = "${config.home.homeDirectory}/.histfile";
        size = 10000;
        save = 10000;
      };
    };
  };
}
