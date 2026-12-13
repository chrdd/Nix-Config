{
  flake.modules.homeManager.zoxide = {
    programs.zoxide = {
      enable = true;
      enableZshIntegration = true; # replaces: eval "$(zoxide init zsh)"
    };
  };
}
